# Review of 38908 v3: matrix of instances, C of existing programs, cost, and the test without each part of the patch.
P=$PWD/new/.forkci/probes; root=$PWD; t=$(mktemp -d); unset CI GITHUB_JOB GITHUB_ACTIONS
echo "--- optimised compilers, both in new/ so that they read the same vlib"
(cd base && "$BASEV" -cc gcc -cflags -O1 -o "$root/new/ob" cmd/v || echo BASE-O1-FAILED) & (cd new && "$NEWV" -cc gcc -cflags -O1 -o "$root/new/on" cmd/v || echo NEW-O1-FAILED) & wait
cd new; ls -la ob on; export t RESULT
F=vlib/v/transform/monomorphize.v; T=vlib/v/tests/generics/generic_receiver_method_alias_argument_test.v
echo "--- the test without each part"
cp $F "$t/mono.v"
part() { cp "$t/mono.v" $F; python3 - "$F" "$1" <<'PY' && ./on -g -o "$PWD/pv" cmd/v > "$t/b" 2>&1 || { echo "PART $1 BUILD-FAILED"; tail -5 "$t/b"; return; }
import sys
f, v = sys.argv[1:]; s = open(f).read()
def rep(a, b, n=1):
    global s
    assert s.count(a) >= 1, a
    s = s.replace(a, b, n)
if v == 'no-own-args': rep('decl GenericFnDecl, args []u32) {\n\tif !t.generic_decl_is_receiver_method(decl.node) {', 'decl GenericFnDecl, args []u32) {\n\tif true || !t.generic_decl_is_receiver_method(decl.node) {')
if v == 'no-checked-alias': rep('if inferred == 0 || isnil(t.tc) || t.cloning_generic_fn_depth > 0 { return inferred }', 'if true || inferred == 0 { return inferred }')
if v in ('no-call-1', 'no-call'): rep('if t.generic_args_contain_alias(node.call_type_args(), call_module) {', 'if false && t.generic_args_contain_alias(node.call_type_args(), call_module) {')
if v in ('no-call-2', 'no-call'): rep('if t.generic_type_text_contains_alias(concrete_ret_id, call_module) {', 'if false && t.generic_type_text_contains_alias(concrete_ret_id, call_module) {')
if v == 'store-receiver-only': rep('if t.generic_args_contain_alias(own_args, decl.module) {', 'if true || t.generic_args_contain_alias(own_args, decl.module) {')
open(f, 'w').write(s)
PY
  for s in "" -no-parallel; do timeout 200 ./pv $s "$T" > "$t/o" 2>&1; echo "PART $1 [$s] rc=$?"; grep -aE 'assert|error|FAIL' "$t/o" | head -4 | cut -c1-200; done
  for p in a_list c_str_println g_nested_results h_generic_fn_concrete_recv i_explicit o_module n_twice_instantiated; do d="$t/pp-$1-$p"; cp -r "$P/$p" "$d"; (cd "$d" && timeout 60 "$root/new/pv" run . > "$t/po" 2>"$t/pe"; echo $? > "$t/prc"); if [ -f "$P/$p/expect" ]; then cmp -s "$t/po" "$P/$p/expect" && r=right || r=WRONG; else r=none; fi; echo "   $p rc=$(cat "$t/prc") $r $(md5sum < "$t/po" | cut -c1-6)"; done; }
for v in nothing no-own-args no-checked-alias no-call-1 no-call-2 no-call store-receiver-only; do part $v; done
cp "$t/mono.v" $F; git status --short | head -5
echo "--- the test, 20 times in parallel mode"
bad=0; for i in $(seq 20); do VCACHE="$t/c$i" timeout 100 ./on -nocache "$T" > /dev/null 2>&1 || bad=$((bad+1)); done; echo "failed $bad of 20"
echo "--- C of existing programs with both compilers"
one() { f=$1; k=$(echo "$f" | tr / _); d=$t/w/$k; mkdir -p "$d/b" "$d/n" "$RESULT/cdiff"
  VTMP=$d/b VCACHE=$d/b timeout 170 ./ob -no-parallel -nocache -o "$d/b.c" "$f" > "$d/b.log" 2>&1; r1=$?
  VTMP=$d/n VCACHE=$d/n timeout 170 ./on -no-parallel -nocache -o "$d/n.c" "$f" > "$d/n.log" 2>&1; r2=$?
  r=same; [ $r1 = $r2 ] || r=DIFFERENT-RC
  if [ $r1 = 0 ] && [ $r2 = 0 ] && ! cmp -s "$d/b.c" "$d/n.c"; then r=DIFFERENT-C; diff "$d/b.c" "$d/n.c" | head -120 > "$RESULT/cdiff/$k.diff"; fi
  echo "$r rc=$r1/$r2 $f"; [ $r1 = $r2 ] || tail -5 "$d/n.log" > "$RESULT/cdiff/$k.err"; rm -f "$d/b.c" "$d/n.c"; }
export -f one
{ echo cmd/v; ls examples/*.v cmd/tools/*.v; ls vlib/v/tests/generics/*_test.v vlib/v/tests/aliases/*_test.v; find vlib/arrays vlib/maps vlib/datatypes vlib/math vlib/x/json2 vlib/json vlib/sync vlib/orm vlib/time vlib/flag vlib/pool vlib/context vlib/net/html vlib/v/tests/comptime vlib/v/tests/fns vlib/v/tests/options vlib/v/tests/sumtypes vlib/v/tests/interfaces -name '*_test.v' 2>/dev/null | grep -v testdata; } > "$t/list"
time timeout 900 xargs -P 4 -I{} bash -c 'one {}' < "$t/list" | sort > "$RESULT/cdiff.txt"
echo "programs $(wc -l < "$t/list") done $(wc -l < "$RESULT/cdiff.txt")"; awk '{print $1}' "$RESULT/cdiff.txt" | sort | uniq -c; grep -v '^same' "$RESULT/cdiff.txt" | head -40; grep ' cmd/v$' "$RESULT/cdiff.txt"
echo "--- those tests, run with both"
for f in $(grep -v '^same' "$RESULT/cdiff.txt" | awk '{print $3}' | grep _test.v | head -40); do for c in ob on; do timeout 200 ./$c "$f" > "$t/o" 2>&1; echo "RUN $c rc=$? $f"; done; done
echo "--- cost"
ms() { local a=$(date +%s%N); "$@" > /dev/null 2>&1; echo $(( ($(date +%s%N) - a) / 1000000 )); }
med() { sort -n | awk '{a[NR]=$1} END {print a[int((NR+1)/2)], "min", a[1]}'; }
for f in cmd/v examples/hello_world.v vlib/x/json2/tests/json2_test.v; do [ -f "$f" ] || [ -d "$f" ] || continue; : > "$t/tb"; : > "$t/tn"; for i in 1 2 3 4 5 6 7 8 9; do ms ./ob -nocache -o "$t/o.c" "$f" >> "$t/tb"; ms ./on -nocache -o "$t/o.c" "$f" >> "$t/tn"; done; echo "TIME $f base $(med < "$t/tb") new $(med < "$t/tn")"; done
echo "--- depth of nested generic calls, ms"
for shape in fn meth list; do for n in 2 4 6 8 10 12 14; do python3 - "$shape" "$n" > "$t/deep.v" <<'PY'
import sys
s, n = sys.argv[1], int(sys.argv[2])
print('type Id = int\nstruct Holder[T] {\n\tvalue T\n}\nfn (h Holder[T]) id[U](u U) U {\n\treturn u\n}\nfn (h Holder[T]) num[U](u U) int {\n\treturn 1\n}\nfn (h Holder[T]) get() T {\n\treturn h.value\n}\nfn id[U](u U) U {\n\treturn u\n}\nfn main() {\n\th := Holder[Id]{1}')
e = 'h.get()'
for i in range(n): e = ('id(' if s == 'fn' else 'h.id(' if s == 'meth' else 'h.num(') + e + ')'
print(f'\tprintln({e})\n}}')
PY
  a=$(ms timeout 60 ./ob -nocache -o "$t/d.c" "$t/deep.v"); timeout 60 ./ob -nocache -o "$t/d.c" "$t/deep.v" > /dev/null 2>&1; ra=$?
  b=$(ms timeout 60 ./on -nocache -o "$t/d.c" "$t/deep.v"); timeout 60 ./on -nocache -o "$t/d.c" "$t/deep.v" > /dev/null 2>&1; rb=$?; echo "DEEP $shape $n base=$a rc=$ra new=$b rc=$rb"; done; done
echo "--- matrix"
python3 -I "$P/matrix.py" "$PWD/ob" "$PWD/on" "$RESULT" "$t" 22
echo; grep -aE '^(REGRESSED|CHANGED|COMPILES-NO-MORE)' "$RESULT/matrix.tsv" | cut -c1-260 | head -150
exit 0
