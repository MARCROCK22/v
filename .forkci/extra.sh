# The capture matrix with the base and the patched compiler, in both modes, and the C that -autofree gives for all cases.
here=$(cd "$(dirname "$0")" && pwd); export RESULT; export CASES=$here/probes/matrix; S=$here/probes/scripts; root=$PWD
t0=$SECONDS; for w in base new; do (cd "$root/$w" && ./v -d ownership -gc none -prealloc -o "$root/$w/v_own" cmd/v || echo "own build failed: $w") & done; wait
echo "compilers built after $((SECONDS-t0))s"; export SHOW="$SHOW"
for w in base new; do for m in ownership autofree; do bash "$S/matrix.sh" ${w}_$m "$root/$w/v_own" -$m & done; done; wait
echo "matrices after $((SECONDS-t0))s"
n='s/fn_literal_[0-9]*/fn_literal/g;s/__anon_fn_[0-9]*/__anon_fn/g'
for m in ownership autofree; do echo "== changed by the patch, -$m"; diff <(sed "$n" "$RESULT/matrix_base_$m.txt") <(sed "$n" "$RESULT/matrix_new_$m.txt") > "$RESULT/diff_$m.txt"; grep -c '^>' "$RESULT/diff_$m.txt"; done
c=$(mktemp -d); mkdir "$c/src"; cp "$CASES"/*.v "$c/src/"; mv "$c/src/y_generic.v" "$c/"; printf "Module { name: 'm' }\n" > "$c/src/v.mod"
{ echo 'module main'; echo; echo 'fn main() {'; for f in "$c"/src/*.v; do k=$(basename "$f" .v); [ $k = common ] || echo "	case_$k(1)"; done; echo '}'; } > "$c/main.v"; mv "$c/main.v" "$c/src/main.v"
for w in base new; do (mkdir -p "$c/$w"; VTMP=$c/$w VCACHE=$c/$w/c "$root/$w/v_own" -autofree -gc none -no-parallel -nocolor -o "$c/$w.c" "$c/src" > "$c/$w.log" 2>&1; echo "autofree C $w: rc=$? $(wc -l < "$c/$w.c") lines $(grep -a -m2 error: "$c/$w.log")") & done; wait
for w in base new; do sed -E "s#/$w/#/X/#g; s#$c/$w#T#g" "$c/$w.c" > "$c/$w.n"; done; cmp "$c/base.n" "$c/new.n" && echo "AUTOFREE C IDENTICAL" || { echo "AUTOFREE C DIFFERS"; diff "$c/base.n" "$c/new.n" | head -40; }
echo "done after $((SECONDS-t0))s"
