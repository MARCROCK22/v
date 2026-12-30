# 38908 v11, second request: only the matrix of callbacks, variables, loops and keys (callbacks.py), which needs its own time.
source new/.forkci/config; P=$PWD/new/.forkci/probes; root=$PWD; t=$(mktemp -d); unset CI GITHUB_JOB GITHUB_ACTIONS
echo "--- optimised compilers, both in new/ so that they read the same vlib"
(cd base && "$BASEV" -cc gcc -cflags -O1 -o "$root/new/ob" cmd/v || echo BASE-O1-FAILED) & (cd new && "$NEWV" -cc gcc -cflags -O1 -o "$root/new/on" cmd/v || echo NEW-O1-FAILED) & wait
echo "--- matrix of callbacks"
(cd new && python3 -B -I "$P/callbacks.py" "$PWD/ob" "$PWD/on" "$RESULT" "$t" 24)
cut -f1 "$RESULT/callbacks.tsv" | sort | uniq -c
echo "--- by kind and context"; cut -f1-3 "$RESULT/callbacks.tsv" | grep -vE '^(right|both-error)' | sort | uniq -c
echo "--- worse"; grep -aE '^(REGRESSED|CHANGED|COMPILES-NO-MORE|compiles-now-other-name)' "$RESULT/callbacks.tsv" | cut -c1-260 | head -300
echo "--- keys"; grep -aP "\t(one|h.names) (key|value beside)|text for key" "$RESULT/callbacks.tsv" | cut -c1-230
echo "--- still wrong"; grep -a '^both-same-wrong' "$RESULT/callbacks.tsv" | cut -c1-200 | head -400
exit 0
