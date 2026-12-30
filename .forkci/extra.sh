# Cost and equality of the walk over comparison operators: one instrumented compiler, walk on and off.
P=$PWD/new/.forkci/probes; A=$P/zz_all; root=$PWD; cd new; mkdir -p "$RESULT/cdiff"; t=$(mktemp -d)
cp vlib/v/markused/markused.v "$t/markused.v"
python3 "$P/proto2.py" && time "$NEWV" -cc gcc -cflags -O1 -o "$PWD/dbg" cmd/v || echo DBG-BUILD-FAILED
cp "$t/markused.v" vlib/v/markused/markused.v
mkdir -p "$t/gen"; body='fn main() {\n\tmut x := []int{}\n\tx << 1\n\tprintln(x)\n}\n'
printf "println('hello')\n" > "$t/gen/hello.v"; printf "$body" > "$t/gen/array.v"
for m in $(cd vlib; find . -maxdepth 3 -name '*.v' -not -name '*_test.v' -printf '%h\n' | sort -u | sed 's#^\./##; s#/#.#g' | grep -vE '^(\.|builtin|v$|v\.|.*(tests|testdata|_test|modules)|js|wasm|_|x\.async|x\.executor)'); do printf "import $m as _\n\n$body" > "$t/gen/import_$m.v"; done
cat > "$t/gen/use_time.v" <<'V'
import time

fn main() {
	println(time.now().year > 2000)
	println(time.unix(3).format())
}
V
cat > "$t/gen/use_big.v" <<'V'
import math.big

fn main() {
	x := big.integer_from_int(7)
	println(x * x == big.integer_from_int(49))
	println(x < x + x)
}
V
cat > "$t/gen/use_os.v" <<'V'
import os

fn main() {
	println(os.args.len)
	println(os.exists('x'))
}
V
cat > "$t/gen/use_json2.v" <<'V'
import x.json2

fn main() {
	println(json2.encode([1, 2]))
}
V
one() { f=$1; k=$(echo "${f#$t/}" | tr / _); d=$t/w/$k; mkdir -p "$d/on" "$d/off"
  VTMP=$d/on VCACHE=$d/on timeout 170 "$PWD/dbg" -no-parallel -nocache -o "$d/on.c" "$f" > "$d/on.log" 2>&1; r1=$?
  V_NO_OPWALK=1 VTMP=$d/off VCACHE=$d/off timeout 170 "$PWD/dbg" -no-parallel -nocache -o "$d/off.c" "$f" > "$d/off.log" 2>&1; r2=$?
  r=same; [ $r1 = $r2 ] || r=DIFFERENT-RC
  if [ $r1 = 0 ] && [ $r2 = 0 ] && ! cmp -s "$d/on.c" "$d/off.c"; then r=DIFFERENT-C; diff "$d/on.c" "$d/off.c" | head -80 > "$RESULT/cdiff/$k.diff"; fi
  w=$(grep -aE '^OP(WALK)' "$d/on.log" | tr '\n' ';')
  echo "$r rc=$r1/$r2 $(wc -c < "$d/on.c" 2>/dev/null)/$(wc -c < "$d/off.c" 2>/dev/null) ${f#$t/} | ${w:-no-question}"
  [ $r1 = 0 ] || tail -3 "$d/on.log" | cut -c1-200 > "$RESULT/cdiff/$k.err"; rm -f "$d/on.c" "$d/off.c"; }
export -f one; export t RESULT
{ ls "$t"/gen/*.v examples/*.v cmd/tools/*.v; grep -rlE '^(pub )?fn \([a-z_]+ [^)]*\) (==|<) \(' vlib --include='*_test.v' | grep -v testdata; } > "$t/list"
time timeout 1500 xargs -P 4 -I{} bash -c 'one {}' < "$t/list" | sort > "$RESULT/walk.txt"
echo "programs $(wc -l < "$t/list") done $(wc -l < "$RESULT/walk.txt")"
echo "outcome:"; awk '{print $1}' "$RESULT/walk.txt" | sort | uniq -c
echo "walk asked: $(grep -c 'OPWALK' "$RESULT/walk.txt"), flipped to true: $(grep -c 'OPWALK true' "$RESULT/walk.txt"), generic before: $(grep -vc 'OPWALK' "$RESULT/walk.txt")"
grep 'OPWALK true' "$RESULT/walk.txt" | cut -c1-400 | head -60
echo "--- slowest walks"; sed -nE 's/^(.*) \|.*us=([0-9]+).*$/\2 \1/p' "$RESULT/walk.txt" | sort -rn | head -12
grep -E 'gen/(hello|array|use_|import_(os|time|math.big|math.decimal|money)\.v)' "$RESULT/walk.txt"
echo "--- V itself"; one cmd/v
echo "--- total time of programs whose decision changes, walk on and off, 6 runs each, ms"
ms() { local a=$(date +%s%N); "$@" > /dev/null 2>&1; echo $(( ($(date +%s%N) - a) / 1000000 )); }
med() { sort -n | awk '{a[NR]=$1} END {print a[int((NR+1)/2)]}'; }
for f in $(grep 'OPWALK true' "$RESULT/walk.txt" | sed -E 's/^[^ ]+ [^ ]+ [^ ]+ ([^ ]+) .*/\1/' | head -8) gen/array.v gen/use_time.v gen/use_big.v; do g=$f; [ -f "$g" ] || g=$t/$f
  on=$(for i in 1 2 3 4 5 6; do ms ./dbg -nocache -o "$t/o.c" "$g"; done | med); off=$(for i in 1 2 3 4 5 6; do V_NO_OPWALK=1 ms ./dbg -nocache -o "$t/o.c" "$g"; done | med); echo "TIME $f on=$on off=$off"; done
echo "--- the prototype on every program of the first run and the new ones"
cp "$t/markused.v" vlib/v/markused/markused.v; python3 "$P/proto2.py"
pr() { p=$1; s=$2; w=$3; n=$(basename "$p"); d=$t/b/$n$s$w; mkdir -p "$d"; cp -r "$p/." "$d"; rm -f "$d/cmd"; [ -f "$p/cmd" ] && [ "${s}" != "" ] && return
  c='"$V" $F run .'; [ -f "$p/cmd" ] && c=$(cat "$p/cmd")
  (cd "$d" && V=$w F=$s VTMP=$d VCACHE=$d timeout 120 bash -c "$c" > out 2>err < /dev/null); cmp -s "$d/out" "$p/expect" && r=right || r=WRONG
  echo "PROTO $r [$s] $n $([ $r = WRONG ] && grep -aE 'error:|undefined' "$d/err" | head -2 | tr '\n' ' ' | cut -c1-220)"; }
export -f pr
for p in "$A"/*/ "$P"/r_*/ "$P"/n_*/; do [ -f "$p/expect" ] || continue; for s in "" -nocache; do echo "${p%/}|$s"; done; done > "$t/plist"
xargs -P 4 -I{} bash -c 'x="{}"; pr "${x%%|*}" "${x##*|}" "$PWD/dbg"' < "$t/plist" | sort > "$RESULT/proto.txt"; awk '{print $2}' "$RESULT/proto.txt" | sort | uniq -c; grep WRONG "$RESULT/proto.txt"
echo "--- tests with the prototype"
./dbg -silent test vlib/v/markused > "$t/log" 2>&1; echo "markused rc=$?"; tail -5 "$t/log"
./dbg -silent test vlib/v/tests/operators vlib/v/tests/generics vlib/v/tests/structs > "$t/log" 2>&1; echo "operators generics structs rc=$?"; tail -8 "$t/log"
./dbg -o v2 cmd/v 2> /dev/null && ./v2 run examples/hello_world.v; echo "self build rc=$?"
echo "--- prototype and the patch for 35173"
git apply "$P/35173-v3.patch" && ./dbg -g -o both cmd/v || echo BOTH-BUILD-FAILED
for f in vlib/v/markused/decl_cache_and_const_roots_test.v vlib/v/tests/comptime/comptime_call_void_test.v vlib/v/tests/comptime/comptime_for_in_default_field_value_test.v vlib/v/tests/generics/generic_call_in_operator_reached_by_lowering_test.v; do timeout 600 ./both -silent test "$f" > "$t/log" 2>&1; echo "BOTH rc=$? $f"; done
rm -rf "$t/b"; xargs -P 4 -I{} bash -c 'x="{}"; pr "${x%%|*}" "${x##*|}" "$PWD/both"' < "$t/plist" | sort > "$RESULT/protoboth.txt"; grep WRONG "$RESULT/protoboth.txt"
exit 0
