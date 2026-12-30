# Review of 38908 v3, second run: what the first one (52639233057, cancelled) did not deliver. Prints everything to the log too.
P=$PWD/new/.forkci/probes; root=$PWD; t=$(mktemp -d); unset CI GITHUB_JOB GITHUB_ACTIONS
echo "--- outputs of the programs"; awk '/^PROBE/{p=/\[default\]/} p' "$RESULT/probes-Linux.txt" | cut -c1-600
(cd base && "$BASEV" -cc gcc -cflags -O1 -o "$root/new/ob" cmd/v || echo BASE-O1-FAILED) & (cd new && "$NEWV" -cc gcc -cflags -O1 -o "$root/new/on" cmd/v || echo NEW-O1-FAILED) & wait
cd new; ls -la ob on; export t RESULT
echo "--- depth of nested generic calls, ms"
ms() { local a=$(date +%s%N); "$@" > /dev/null 2>&1; echo $(( ($(date +%s%N) - a) / 1000000 )); }
for shape in fn meth list; do for n in 2 4 6 8 10 12; do python3 - "$shape" "$n" > "$t/deep.v" <<'PY'
import sys
s, n = sys.argv[1], int(sys.argv[2])
print('type Id = int\nstruct Holder[T] {\n\tvalue T\n}\nfn (h Holder[T]) id[U](u U) U {\n\treturn u\n}\nfn (h Holder[T]) num[U](u U) int {\n\treturn 1\n}\nfn (h Holder[T]) get() T {\n\treturn h.value\n}\nfn id[U](u U) U {\n\treturn u\n}\nfn main() {\n\th := Holder[Id]{1}')
e = 'h.get()'
for i in range(n): e = ('id(' if s == 'fn' else 'h.id(' if s == 'meth' else 'h.num(') + e + ')'
print(f'\tprintln({e})\n}}')
PY
  for c in ob on; do a=$(date +%s%N); timeout 40 ./$c -nocache -o "$t/d.c" "$t/deep.v" > "$t/do" 2>&1; r=$?; echo "DEEP $shape $n $c rc=$r $(( ($(date +%s%N) - a) / 1000000 ))ms $(grep -am1 error "$t/do" | cut -c1-120)"; done; done; done
echo "--- cost"
med() { sort -n | awk '{a[NR]=$1} END {print a[int((NR+1)/2)], "min", a[1]}'; }
for f in cmd/v examples/hello_world.v; do : > "$t/tb"; : > "$t/tn"; for i in 1 2 3 4 5 6 7 8 9; do ms ./ob -nocache -o "$t/o.c" "$f" >> "$t/tb"; ms ./on -nocache -o "$t/o.c" "$f" >> "$t/tn"; done; echo "TIME $f base $(med < "$t/tb") new $(med < "$t/tn")"; done
echo "--- matrix"
python3 -I "$P/matrix.py" "$PWD/ob" "$PWD/on" "$RESULT" "$t" 18
grep -aE '^(REGRESSED|CHANGED|COMPILES-NO-MORE)' "$RESULT/matrix.tsv" | cut -c1-260 | head -250
echo "--- C of existing programs with both compilers, without the name of the compiler and of the output"
one() { f=$1; k=$(echo "$f" | tr / _); d=$t/w/$k; mkdir -p "$d/b" "$d/n" "$RESULT/cdiff"
  for c in b n; do VTMP=$d/$c VCACHE=$d/$c timeout 170 ./o$c -no-parallel -nocache -o "$d/$c.c" "$f" > "$d/$c.log" 2>&1; echo $? > "$d/$c.rc"; [ -f "$d/$c.c" ] && sed -E "s#$PWD/o[bn]\b#VEXE#g; s#$d/[bn]\b#OUT#g; s#\./o[bn]\b#VEXE#g" "$d/$c.c" > "$d/$c.s"; done
  r1=$(cat "$d/b.rc"); r2=$(cat "$d/n.rc"); r=same; [ $r1 = $r2 ] || r=DIFFERENT-RC
  if [ $r1 = 0 ] && [ $r2 = 0 ] && ! cmp -s "$d/b.s" "$d/n.s"; then r=DIFFERENT-C; diff "$d/b.s" "$d/n.s" | head -120 > "$RESULT/cdiff/$k.diff"; fi
  echo "$r rc=$r1/$r2 $f"; [ $r1 = $r2 ] || tail -5 "$d/n.log" > "$RESULT/cdiff/$k.err"; rm -f "$d"/[bn].[cs]; }
export -f one
{ echo cmd/v; ls vlib/v/tests/generics/*_test.v vlib/v/tests/aliases/*_test.v; find vlib/arrays vlib/maps vlib/datatypes vlib/x/json2 vlib/math vlib/sync vlib/orm -name '*_test.v' | grep -v testdata; ls examples/*.v; } > "$t/list"
time timeout 600 xargs -P 4 -I{} bash -c 'one {}' < "$t/list" > "$RESULT/cdiff.txt"
echo "programs $(wc -l < "$t/list") done $(wc -l < "$RESULT/cdiff.txt")"; awk '{print $1}' "$RESULT/cdiff.txt" | sort | uniq -c; grep ' cmd/v$' "$RESULT/cdiff.txt"; grep -v '^same' "$RESULT/cdiff.txt" | head -30
for x in $(ls "$RESULT"/cdiff/*.diff 2>/dev/null | head -4); do echo "== $x"; head -12 "$x" | cut -c1-200; done
for f in $(grep -v '^same' "$RESULT/cdiff.txt" | awk '{print $3}' | grep _test.v | head -30); do for c in ob on; do timeout 200 ./$c "$f" > "$t/o" 2>&1; echo "RUN $c rc=$? $f"; done; done
exit 0
