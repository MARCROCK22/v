# 38915 v8 on top of 38908 v10: near tests, single lines, self-build, the matrix of alias kinds and expressions.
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
(cd new && LINES_LIMIT=300 python3 -B -I "$P/lines5.py" "$PWD/ob" "$PWD/on" "$t" "$P"/[aefoq][0-9]*/)
echo "--- self-build"
(cd new && ./on -o v2 cmd/v && ./v2 run examples/hello_world.v && ./v2 -o v3 cmd/v && ./v3 run examples/hello_world.v && echo "SELFBUILD ok" || echo "SELFBUILD FAILED"; rm -f v2 v3)
echo "--- matrix"
(cd new && python3 -B -I "$P/matrix.py" "$PWD/ob" "$PWD/on" "$RESULT" "$t" 14)
echo; cut -f1 "$RESULT/matrix.tsv" | sort | uniq -c; grep -aE '^(REGRESSED|CHANGED|COMPILES-NO-MORE)' "$RESULT/matrix.tsv" | cut -c1-260 | head -200
exit 0
