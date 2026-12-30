# 38908 v5: tests near the change, single lines, cost, C of existing programs. The test without each part and the matrix are in another job.
source new/.forkci/config; P=$PWD/new/.forkci/probes; root=$PWD; t=$(mktemp -d); unset CI GITHUB_JOB GITHUB_ACTIONS; export t RESULT P root VTEST_HIDE_OK=1 VJOBS=4 VTEST_TIMEOUT=600
echo "--- optimised compilers, both in new/ so that they read the same vlib"
(cd base && "$BASEV" -cc gcc -cflags -O1 -o "$root/new/ob" cmd/v || echo BASE-O1-FAILED) & (cd new && "$NEWV" -cc gcc -cflags -O1 -o "$root/new/on" cmd/v || echo NEW-O1-FAILED) & wait
echo "--- near tests"
: > "$t/failed"
(cd new && VTEST_FAILED_LIST=$t/failed timeout 1500 ./on -silent test $NEAR > "$RESULT/near.log" 2>&1; echo "NEAR rc=$?: $NEAR"; grep -a Summary "$RESULT/near.log" | tail -1)
sort -u "$t/failed" | while read -r f; do [ -n "$f" ] || continue; f="vlib/${f#*vlib/}"
  (cd new && timeout 600 ./on -silent test "$f") > "$t/n.log" 2>&1; rn=$?; rb=absent; [ ! -f "base/$f" ] || { (cd base && timeout 600 "$BASEV" -silent test "$f") > /dev/null 2>&1; rb=$?; }
  echo "NEAR-FAIL new=$rn base=$rb $f"; grep -aE 'assert|error:|panic' "$t/n.log" | head -5 | cut -c1-220; done
echo "--- the lines of the programs that are not right as a whole, each alone"
(cd new && LINES_LIMIT=600 python3 -B -I "$P/lines5.py" "$PWD/ob" "$PWD/on" "$t" "$P"/n[0-9]*/ "$P"/q[0-9]*/ "$P/l_struct_init/")
echo "--- cost, ms: median and minimum of 7"
cd new; ms() { local a=$(date +%s%N); "$@" > /dev/null 2>&1; echo $(( ($(date +%s%N) - a) / 1000000 )); }; med() { sort -n | awk '{a[NR]=$1} END {print a[int((NR+1)/2)], "min", a[1]}'; }
for f in cmd/v vlib/v/tests/generics/generics_test.v; do : > "$t/tb"; : > "$t/tn"; for i in 1 2 3 4 5 6 7; do ms ./ob -nocache -o "$t/o.c" "$f" >> "$t/tb"; ms ./on -nocache -o "$t/o.c" "$f" >> "$t/tn"; done; echo "TIME $f base $(med < "$t/tb") new $(med < "$t/tn")"; done
echo "--- C of existing programs with both compilers"
one() { f=$1; k=$(echo "$f" | tr / _); d=$t/w/$k; mkdir -p "$d/b" "$d/n" "$RESULT/cdiff"
  VTMP=$d/b VCACHE=$d/b timeout 170 ./ob -no-parallel -nocache -o "$d/b.c" "$f" > "$d/b.log" 2>&1; r1=$?; VTMP=$d/n VCACHE=$d/n timeout 170 ./on -no-parallel -nocache -o "$d/n.c" "$f" > "$d/n.log" 2>&1; r2=$?
  for x in b n; do [ -f "$d/$x.c" ] && sed -i -E 's/V [0-9.]+ [0-9a-f]{7,}[^"]*//; s#/(ob|on)"#/v"#g; s/\b[0-9a-f]{7,40}\b/HASH/g' "$d/$x.c"; done
  r=same; [ $r1 = $r2 ] || r=DIFFERENT-RC; if [ $r1 = 0 ] && [ $r2 = 0 ] && ! cmp -s "$d/b.c" "$d/n.c"; then r=DIFFERENT-C; diff "$d/b.c" "$d/n.c" | head -120 > "$RESULT/cdiff/$k.diff"; fi
  echo "$r rc=$r1/$r2 $f"; rm -f "$d/b.c" "$d/n.c"; }
export -f one; { echo cmd/v; ls vlib/v/tests/generics/*_test.v vlib/v/tests/aliases/*_test.v; find vlib/arrays vlib/maps vlib/datatypes vlib/x/json2 vlib/orm vlib/veb -name '*_test.v' | grep -v testdata; } > "$t/list"
timeout 300 xargs -P 4 -I{} bash -c 'one {}' < "$t/list" | sort > "$RESULT/cdiff.txt"; echo "programs $(wc -l < "$t/list") done $(wc -l < "$RESULT/cdiff.txt")"; awk '{print $1}' "$RESULT/cdiff.txt" | sort | uniq -c; grep -v '^same' "$RESULT/cdiff.txt" | head -40
exit 0
