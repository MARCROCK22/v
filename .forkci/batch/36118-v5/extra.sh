#!/usr/bin/env bash
# 36118 v5 against v4 (v5 + the pattern lock) and against v5 without the dispatch part: tests, C of the programs near these parts, results where the C differs.
source new/.forkci/config; noci="env -u GITHUB_JOB -u CI -u GITHUB_ACTIONS"; export VJOBS=4 VTEST_HIDE_OK=1 VTEST_TIMEOUT=600
root=$PWD; P=$root/new/.forkci/probes; M=$P/zz_matrix; N=$P/zz_v5; t=$(mktemp -d); bad=0; export root t noci RESULT
T1=vlib/v/tests/generic_box_of_main_type_named_like_lib_type/generic_box_of_main_type_named_like_lib_type_test.v
T2=vlib/v/tests/main_type_named_like_module_type_in_generics/main_test.v
echo "== compilers: base, new = v5, v4 = v5 + lock, nod = v5 without the dispatch part"
cp -a new v4 && cp -a new nod || exit 1
(cd v4 && python3 "$N/parts5.py" lock) && (cd nod && python3 "$N/parts5.py" nodispatch) || { echo "parts not made"; exit 1; }
for x in base new v4 nod; do mkdir -p "$t/b_$x"; (cd "$x" && VTMP=$t/b_$x VCACHE=$t/b_$x $noci ./v -cc gcc -cflags -O1 -o von cmd/v > "$t/b_$x.log" 2>&1) & done; wait
for x in base new v4 nod; do [ -x "$x/von" ] || { echo "$x not built: $(tail -3 "$t/b_$x.log")"; exit 1; }; done
echo "== the new tests; at $SECONDS s (v4 must pass, or the copies are not good)"
for x in new v4 nod; do for f in $T1 $T2; do mkdir -p "$t/w_$x"
  (cd "$x" && VTMP=$t/w_$x VCACHE=$t/w_$x $noci timeout 200 ./von -silent test "$f") > "$t/o" 2>&1; r=$?; echo "TEST $x rc=$r $f"
  [ $r = 0 ] || { grep -aE 'assert|error|panic|value' "$t/o" | head -8; [ $x = nod ] || bad=1; }; done; done
python3 "$N/gen_v5.py" "$t/cells" | grep -E '^(new|old) ' > "$t/near" || { echo "PROGRAMS NOT MADE"; exit 1; }
# cmp3 <name> <folder> <file or .> : C of the three compilers; prints `C <v4> <nod> <name>`, each same, DIFF or rc.
cmp3() { n=$1; k=$(echo "$n" | tr / _); d=$t/s$SLOT; mkdir -p "$d"
  for x in new v4 nod; do mkdir -p "$d/$x"; (cd "$2" && VTMP=$d/$x VCACHE=$d/$x $noci timeout 100 "$root/$x/von" -no-parallel -nocache -o "$d/$x.c" "$3" > "$d/$x.log" 2>&1); echo "rc=$?" > "$d/$x.txt"
    if [ -f "$d/$x.c" ]; then cat "$d/$x.c" >> "$d/$x.txt"; rm -f "$d/$x.c"; else cat "$d/$x.log" >> "$d/$x.txt"; fi
    sed -E -i "s#$d/$x#DIR#g; s#$root/(new|v4|nod)/#/X/#g; s#\b[0-9a-f]{7,40}\b#HASH#g" "$d/$x.txt"; done
  r=; for x in v4 nod; do if cmp -s "$d/new.txt" "$d/$x.txt"; then r="$r same"; else r="$r DIFF"; diff "$d/new.txt" "$d/$x.txt" | head -40 > "$RESULT/cdiff/$x.$k.diff"; fi; done
  echo "C$r $(head -1 "$d/new.txt") $n"; }
cell() { cmp3 "$1" "$t/cells/$1/c" .; }
file() { cmp3 "$1" "$root/new" "$1"; }
export -f cmp3 cell file; mkdir -p "$RESULT/cdiff"
count() { echo "listed $1, done $(wc -l < "$2"): $(awk '{print "v4:"$2, "nod:"$3, $4}' "$2" | sort | uniq -c | tr '\n' ';')"; }
echo "== C of the programs near the parts, v5 against v4 and nod; at $SECONDS s"
cut -d' ' -f2 "$t/near" | timeout 600 xargs -P 4 --process-slot-var=SLOT -I{} bash -c 'cell {}' > "$RESULT/ccells.txt"
count "$(wc -l < "$t/near")" "$RESULT/ccells.txt"; grep DIFF "$RESULT/ccells.txt" | head -60
echo "== C of existing tests; at $SECONDS s"; cd new || exit 1
{ ls vlib/veb/csrf/csrf_test.v vlib/veb/tests/*_test.v; find vlib/v/tests -name '*_test.v' | grep -E 'named_like|collision|same_name|homonym'; ls vlib/v/tests/interfaces/*_test.v vlib/v/tests/generics/*interface*_test.v; } 2>/dev/null | awk '!s[$0]++' > "$t/fl"; cd "$root" || exit 1
timeout 240 xargs -P 4 --process-slot-var=SLOT -I{} bash -c 'file {}' < "$t/fl" > "$RESULT/cfiles.txt"
count "$(wc -l < "$t/fl")" "$RESULT/cfiles.txt"; grep DIFF "$RESULT/cfiles.txt" | head -40
cells() { BASEV=$root/$1/von NEWV=$root/$2/von python3 "$M/run.py" "$t/cells" "$3" "$RESULT/$4" "$5"; }
awk '$2 == "DIFF" {print $NF}' "$RESULT/ccells.txt" | head -150 > "$t/l4"; awk '$3 == "DIFF" {print $NF}' "$RESULT/ccells.txt" | head -150 > "$t/ln"
echo "== where the C differs: v4 is the base, v5 is new (REGRESSION = v5 needs the lock); at $SECONDS s"
if [ -s "$t/l4" ]; then cells v4 new "$t/l4" lock 240; cat "$RESULT/lock.txt"; grep -q '^REGRESSION' "$RESULT/lock.txt" && bad=1; fi
echo "== where the C differs: v5 is the base, nod is new (REGRESSION = the dispatch part is needed); at $SECONDS s"
if [ -s "$t/ln" ]; then cells new nod "$t/ln" nodispatch 240; cat "$RESULT/nodispatch.txt"; fi
echo "== the new forms, master against v5; at $SECONDS s"
grep -E '^new .*__(st|as|en|ai)__st$' "$t/near" | cut -d' ' -f2 > "$t/nf"; cells base new "$t/nf" forms 300; cat "$RESULT/forms.txt"; grep -q '^REGRESSION' "$RESULT/forms.txt" && bad=1
echo "end at $SECONDS s"; exit $bad
