# Lambdas in generic functions: near tests, single lines, error samples, self-build.
source new/.forkci/config; P=$PWD/new/.forkci/probes; root=$PWD; t=$(mktemp -d); unset CI GITHUB_JOB GITHUB_ACTIONS; export t RESULT P root VTEST_HIDE_OK=1 VJOBS=4 VTEST_TIMEOUT=600
echo "--- optimised compilers, both in new/ so that they read the same vlib"
(cd base && "$BASEV" -cc gcc -cflags -O1 -o "$root/new/ob" cmd/v || echo BASE-O1-FAILED) & (cd new && "$NEWV" -cc gcc -cflags -O1 -o "$root/new/on" cmd/v || echo NEW-O1-FAILED) & wait
echo "--- the lines of the programs that are not right as a whole, each alone"
(cd new && LINES_LIMIT=700 python3 -B -I "$P/lines5.py" "$PWD/ob" "$PWD/on" "$t" "$P"/[a-df-z][0-9]*/)
exit 0
