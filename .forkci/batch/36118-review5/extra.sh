#!/usr/bin/env bash
# 36118 v5, second review: C of programs without a homonym (must be the same), and the matrix with other kinds of the library's own type.
source new/.forkci/config; noci="env -u GITHUB_JOB -u CI -u GITHUB_ACTIONS"; export VJOBS=4 VTEST_HIDE_OK=1
root=$PWD; P=$root/new/.forkci/probes; M=$P/zz_matrix; t=$(mktemp -d); bad=0; export root t noci RESULT
mkdir -p "$t/base" "$t/new" "$RESULT/cdiff"
(cd base && VTMP=$t/base VCACHE=$t/base $noci "$BASEV" -cc gcc -cflags -O1 -o vo5 cmd/v > "$t/base.log" 2>&1) &
(cd new && VTMP=$t/new VCACHE=$t/new $noci "$NEWV" -cc gcc -cflags -O1 -o vo5 cmd/v > "$t/new.log" 2>&1) &
wait
for x in base new; do [ -x "$x/vo5" ] || { echo "$x not built: $(tail -3 "$t/$x.log")"; exit 1; }; done
# cmp2 <name> <folder> <file or .> : C of both compilers
cmp2() { n=$1; k=$(echo "$n" | tr / _); d=$t/s$SLOT; mkdir -p "$d/base" "$d/new"
  for x in base new; do f=$3; dir=$2; [ "$dir" != FILE ] || dir=$root/$x
    (cd "$dir" && VTMP=$d/$x VCACHE=$d/$x $noci timeout 100 "$root/$x/vo5" -no-parallel -nocache -o "$d/$x.c" "$f" > "$d/$x.log" 2>&1); echo "rc=$?" > "$d/$x.txt"
    if [ -f "$d/$x.c" ]; then cat "$d/$x.c" >> "$d/$x.txt"; rm -f "$d/$x.c"; else cat "$d/$x.log" >> "$d/$x.txt"; fi
    sed -E -i "s#$d/$x#DIR#g; s#$root/(new|base)/#/X/#g; s#\b[0-9a-f]{7,40}\b#HASH#g" "$d/$x.txt"; done
  if cmp -s "$d/base.txt" "$d/new.txt"; then echo "C same $(head -1 "$d/new.txt") $n"; else echo "C DIFF $(head -1 "$d/base.txt") $(head -1 "$d/new.txt") $n"; diff "$d/base.txt" "$d/new.txt" | head -60 > "$RESULT/cdiff/$k.diff"; fi; }
prog() { cmp2 "$1" "$P/$1" .; }
file() { cmp2 "$1" FILE "$1"; }
export P; export -f cmp2 prog file
echo "== C of the controls (no homonym), base against v5; at $SECONDS s"
(cd "$P" && ls -d ./*_ctl) | sed 's#^\./##' > "$t/ctl"
timeout 300 xargs -P 4 --process-slot-var=SLOT -I{} bash -c 'prog {}' < "$t/ctl" > "$RESULT/cctl.txt"
echo "listed $(wc -l < "$t/ctl"), done $(wc -l < "$RESULT/cctl.txt"): $(cut -d' ' -f2 "$RESULT/cctl.txt" | sort | uniq -c | tr '\n' ';')"; grep DIFF "$RESULT/cctl.txt"
echo "== the library's own Ban is an enum, alias, sum type, interface, generic, or comes from another module; at $SECONDS s"
python3 "$M/gen.py" "$t/cells" > "$t/all" || { echo "PROGRAMS NOT MADE"; exit 1; }
grep -E '^(is|as|match|anyis|ctif|fields|clofn|pair)__(st|as|en|ai|sc)__(en|ai|as|su|if|ge|se|ot)$' "$t/all" > "$t/kinds"
BASEV=$root/base/vo5 NEWV=$root/new/vo5 python3 "$M/run.py" "$t/cells" "$t/kinds" "$RESULT/kinds" 900
cat "$RESULT/kinds.txt"; if grep -q '^REGRESSION' "$RESULT/kinds.txt"; then bad=1; fi
echo "== C of existing tests, base against v5; at $SECONDS s"
(cd new && ls vlib/v/tests/generics/*_test.v vlib/v/tests/interfaces/*_test.v vlib/v/tests/sumtypes/*_test.v vlib/x/json2/tests/*_test.v vlib/orm/*_test.v vlib/veb/tests/*_test.v 2>/dev/null) | shuf --random-source=<(yes 36118) > "$t/files"
timeout 420 xargs -P 4 --process-slot-var=SLOT -I{} bash -c 'file {}' < "$t/files" > "$RESULT/cfiles.txt"
echo "listed $(wc -l < "$t/files"), done $(wc -l < "$RESULT/cfiles.txt"): $(cut -d' ' -f2 "$RESULT/cfiles.txt" | sort | uniq -c | tr '\n' ';')"; grep DIFF "$RESULT/cfiles.txt" | head -40
echo "end at $SECONDS s"; exit $bad
