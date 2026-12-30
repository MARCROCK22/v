#!/usr/bin/env bash
(
# User time of the two optimized compilers for the same sources, alternating, best of N.
set -uo pipefail
cd "$(dirname "$NEWV")"; cp "$BASEV" ./tb; cp "$NEWV" ./tn; export VTMP=/tmp/tm VCACHE=/tmp/tmc; mkdir -p $VTMP $VCACHE
for src in cmd/tools/vfmt.v cmd/tools/vdoc cmd/v; do
  for i in 1 2 3 4 5 6 7 8; do for c in tb tn; do
    t=$( { /usr/bin/time -f '%U' ./$c -no-parallel -o /tmp/tm/x.c "$src" > /dev/null 2>/dev/null; } 2>&1 | tail -1 ); echo "$c $t"; done; done > /tmp/tm/r
  awk -v s="$src" '{n[$1]++; if (!($1 in m) || $2<m[$1]) m[$1]=$2; a[$1]+=$2} END{printf "TIME %s base min %.2f avg %.2f  new min %.2f avg %.2f\n", s, m["tb"], a["tb"]/n["tb"], m["tn"], a["tn"]/n["tn"]}' /tmp/tm/r
done; rm -f tb tn
exit 0
)
(
# The input/output programs, V scripts among them, with both compilers.
set -uo pipefail
for v in "$BASEV" "$NEWV"; do (cd "$(dirname "$v")"; timeout 900 env -u CI -u GITHUB_ACTIONS -u GITHUB_JOB "$v" -silent test vlib/v/slow_tests/inout/compiler_test.v > "/tmp/inout.log" 2>&1; echo "INOUT $v rc=$?"; tail -25 /tmp/inout.log); done
exit 0
)
(
# Compares the obligations of `args` in vlib/v/verify/call_arguments_test.v with and without a
# constant `derived` in the caller's module. No solver is needed: equal queries, equal results.
set -uo pipefail
command -v z3 cvc5 || echo "VERIFY no solver on this runner"
for v in "$BASEV" "$NEWV"; do cd "$(dirname "$v")"
cat > vlib/v/verify/zz_35925_test.v <<'V'
module verify

fn queries(caller string) ![]string {
	program := generate_sources([
		SourceFile{
			file:          'amounts/values.v'
			module_name:   'amounts'
			is_dependency: true
			source:        'module amounts
pub const tenth = 0.1
pub const derived = tenth + 0.0
pub const copied = derived'
		},
		SourceFile{
			file:        'main.v'
			module_name: 'main'
			imports:     {
				'amounts': 'amounts'
			}
			source:      'module main
import amounts
${caller}
fn first(v f64, tag int) f64
	ensures result == v || (result != result && v != v)
{ return v }
fn args(flag bool) {
	x := f32(0.1)
	saved := first(x + amounts.derived, if flag { 0 } else { 1 })
	alias := first(x + amounts.copied, if flag { 0 } else { 1 })
	assert alias == saved
}'
		},
	], 64)!
	return program.obligations.filter(it.function_name == 'args').map(it.condition + '\n' + it.smtlib)
}

fn test_queries() ! {
	plain := queries('const other = f64(0.3)')!
	shadowed := queries('const derived = f64(0.3)')!
	println('obligations ${plain.len} ${shadowed.len} bytes ${plain.join('').len}')
	assert plain.len > 0
	assert plain == shadowed
}
V
./$(basename "$v") test vlib/v/verify/zz_35925_test.v > /tmp/zz.log 2>&1; echo "VERIFY model $v rc=$?"; grep -a -m3 -E 'obligations|assert|error' /tmp/zz.log | cut -c1-200; rm -f vlib/v/verify/zz_35925_test.v; done
exit 0
)
(
# Compares the C that the base compiler and the patched one generate for the same sources.
set -uo pipefail
cd "$(dirname "$NEWV")"; exe=; [ "${RUNNER_OS:-}" = Windows ] && exe=.exe
cp "$BASEV" ./vb$exe; cp "$NEWV" ./vn$exe; mkdir -p /tmp/cd/b /tmp/cd/n "$RESULT/cdiff"; export HB=$(git -C "$(dirname "$BASEV")" rev-parse HEAD | cut -c1-7) HN=$(git rev-parse HEAD | cut -c1-7); echo "commits $HB $HN"; export VTMP=/tmp/cd/t VCACHE=/tmp/cd/c exe; mkdir -p $VTMP $VCACHE
one() { n=$(echo "$1" | tr / _); 
  timeout 100 ./vb$exe -no-parallel -o /tmp/cd/b/$n.c "$1" > /tmp/cd/b/$n.log 2>&1; rb=$?
  timeout 100 ./vn$exe -no-parallel -o /tmp/cd/n/$n.c "$1" > /tmp/cd/n/$n.log 2>&1; rn=$?
  sed -i -E "s#/new/v[bn]\b#/new/v#g; s#\"($HB|$HN)\", 7#\"commit\", 7#" /tmp/cd/b/$n.c /tmp/cd/n/$n.c 2>/dev/null
  if [ $rb != $rn ]; then echo "RC $1 base=$rb new=$rn"; tail -8 /tmp/cd/n/$n.log; 
  elif [ $rb != 0 ]; then echo "BOTHFAIL $1 $rb"; [ -z "${SHOW:-}" ] || tail -5 /tmp/cd/n/$n.log; 
  elif cmp -s /tmp/cd/b/$n.c /tmp/cd/n/$n.c; then echo "SAME $1 $(wc -l < /tmp/cd/n/$n.c)"; 
  else echo "CDIFF $1 $(diff /tmp/cd/b/$n.c /tmp/cd/n/$n.c | grep -c '^[<>]')"; diff -U2 /tmp/cd/b/$n.c /tmp/cd/n/$n.c | head -400 > "$RESULT/cdiff/$n.diff"; fi
  rm -f /tmp/cd/[bn]/$n.*; }
export -f one; export RESULT
printf '%s\n' cmd/v cmd/tools/vdoc cmd/tools/vfmt.v cmd/tools/vpm | SHOW=1 xargs -P 4 -I{} bash -c 'one {}' > "$RESULT/cdiff-main.txt"; cat "$RESULT/cdiff-main.txt"
{ ls examples/*.v cmd/tools/*.v | grep -v _test.v; find vlib/v/tests -name '*_test.v'; find vlib -name '*_test.v' -not -path 'vlib/v/*'; } | LC_ALL=C sort -u | shuf --random-source=<(yes 2>/dev/null) 2>/dev/null | head -${CORPUS:-900} > /tmp/corpus
time timeout ${CORPUS_TIME:-900} xargs -P 4 -I{} bash -c 'one {}' < /tmp/corpus > "$RESULT/cdiff-corpus.txt"
cut -d' ' -f1 "$RESULT/cdiff-corpus.txt" | grep -E '^(SAME|CDIFF|RC|BOTHFAIL)$' | sort | uniq -c; grep -E '^(CDIFF|RC)' "$RESULT/cdiff-corpus.txt" | head -60
exit 0
)
exit 0
