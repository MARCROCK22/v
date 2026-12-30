# A lambda in `any`, `all`, `filter`, `count` and `sorted` gets the element type: near tests, single lines, error samples, self-build.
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
(cd new && LINES_LIMIT=300 python3 -B -I "$P/lines5.py" "$PWD/ob" "$PWD/on" "$t" "$P"/[a-df-z][0-9]*/)
echo "--- the error samples"
# V_CI_MUSL=1 only skips the sample gg_code.vv, which needs the X11 headers that the job does not have
errors() { (cd "$1" && V_CI_MUSL=1 VTEST_TIMEOUT=1200 timeout 1200 "$2" -silent test vlib/v/compiler_errors_test.v) > "$RESULT/errors.$1.log" 2>&1; rc=$?; echo "ERRORS $1 rc=$rc"; grep -a "Summary for" "$RESULT/errors.$1.log"
  grep -aoE "^(.\[[0-9A-Z]+)*FAIL +\[ *[0-9]+/[0-9]+\].*" "$RESULT/errors.$1.log" | grep -oE "vlib/[^ ]+" | sort -u > "$RESULT/errors.$1.txt"; return $rc; }
errors new "$NEWV" || { errors base "$BASEV"; echo "failed with the patch only:"; comm -13 "$RESULT/errors.base.txt" "$RESULT/errors.new.txt"; }
echo "--- self-build"
(cd new && ./on -o v2 cmd/v && ./v2 run examples/hello_world.v && ./v2 -o v3 cmd/v && ./v3 run examples/hello_world.v && echo "SELFBUILD ok" || echo "SELFBUILD FAILED"; rm -f v2 v3)
exit 0
