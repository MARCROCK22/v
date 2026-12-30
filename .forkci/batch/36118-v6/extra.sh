#!/usr/bin/env bash
# 36118 v6: each part of the patch is taken away once (nlk lock, nod dispatch, nfx the two new parts = v4, nas `as`): tests, C and results.
source new/.forkci/config; noci="env -u GITHUB_JOB -u CI -u GITHUB_ACTIONS"; export VJOBS=4 VTEST_HIDE_OK=1 VTEST_TIMEOUT=600
root=$PWD; P=$root/new/.forkci/probes; M=$P/zz_matrix; t=$(mktemp -d); bad=0; export root t noci RESULT
T1=vlib/v/tests/generic_box_of_main_type_named_like_lib_type/generic_box_of_main_type_named_like_lib_type_test.v
T2=vlib/v/tests/main_type_named_like_module_type_in_generics/main_test.v
echo "== compilers: base, new = v6, nlk, nod, nfx, nas"
part() { cp -a new "$1" && (cd "$1" && python3 "$P/zz_v6/parts6.py" "$2") || { echo "part $2 not made"; exit 1; }; }
part nlk lock; part nod nodispatch; part nfx nofix; part nas noas
build() { o=-O1; [ "$1" != nas ] || o=-O0; mkdir -p "$t/b_$1"; cd "$root/$1" && VTMP=$t/b_$1 VCACHE=$t/b_$1 $noci ./v -cc gcc -cflags $o -o von cmd/v > "$t/b_$1.log" 2>&1; }
export -f build; printf '%s\n' new base nlk nod nfx nas | xargs -P 4 -I{} bash -c 'build {}'
for x in base new nlk nod nfx nas; do [ -x "$x/von" ] || { echo "$x not built: $(tail -3 "$t/b_$x.log")"; exit 1; }; done
echo "== the new tests, new must pass and each of the others must fail in the first; at $SECONDS s"
for x in new nlk nod nfx nas; do for f in $T1 $T2; do mkdir -p "$t/w_$x"
  (cd "$x" && VTMP=$t/w_$x VCACHE=$t/w_$x $noci timeout 200 ./von -silent test "$f") > "$t/o" 2>&1; r=$?; echo "TEST $x rc=$r $f"
  [ $r = 0 ] || { grep -aE 'assert|error|panic|value' "$t/o" | head -8; [ $x != new ] || bad=1; }; done; done
python3 "$P/zz_v5/gen_v5.py" "$t/cells" | grep -E '^(new|old) ' > "$t/near" || { echo "PROGRAMS NOT MADE"; exit 1; }
# cmpn <name> <folder> <file or .> <compilers> : C of new and of the others; prints `C <x>:same|<x>:DIFF ... rc=<rc of new> <name>`.
# Names with a hash of a path, the path of the compiler and the lengths of paths differ in each folder: they are made equal.
cmpn() { n=$1; k=$(echo "$n" | tr / _); d=$t/s$SLOT; mkdir -p "$d"
  for x in new $4; do mkdir -p "$d/$x"; (cd "$2" && VTMP=$d/$x VCACHE=$d/$x $noci timeout 100 "$root/$x/von" -no-parallel -nocache -o "$d/$x.c" "$3" > "$d/$x.log" 2>&1); echo "rc=$?" > "$d/$x.txt"
    if [ -f "$d/$x.c" ]; then cat "$d/$x.c" >> "$d/$x.txt"; rm -f "$d/$x.c"; else cat "$d/$x.log" >> "$d/$x.txt"; fi
    sed -E -i "s#$d/$x#DIR#g; s#$root/(new|base|nlk|nod|nfx)/#/X/#g; s#\"/X/(von|v)\"#\"/X/V\"#g; s#(\"[^\"]*(/X/|DIR)[^\"]*\", )[0-9]+#\1N#g; s#__discard_[0-9]+_#__discard_H_#g; s#\b[0-9a-f]{7,40}\b#HASH#g" "$d/$x.txt"; done
  r=; for x in $4; do if cmp -s "$d/new.txt" "$d/$x.txt"; then r="$r $x:same"; else r="$r $x:DIFF"; diff "$d/new.txt" "$d/$x.txt" | head -60 > "$RESULT/cdiff/$x.$k.diff"; fi; done
  echo "C$r $(head -1 "$d/new.txt") $n"; }
cell() { cmpn "$1" "$t/cells/$1/c" . 'nlk nod nfx'; }
file() { cmpn "$1" "$root/new" "$1" 'base nfx'; }
export -f cmpn cell file; mkdir -p "$RESULT/cdiff"
count() { echo "listed $1, done $(wc -l < "$2"): $(awk '{$1 = $NF = ""; print}' "$2" | sort | uniq -c | tr '\n' ';')"; }
echo "== C of the programs near the parts; nfx must be the same; at $SECONDS s"
cut -d' ' -f2 "$t/near" | timeout 500 xargs -P 4 --process-slot-var=SLOT -I{} bash -c 'cell {}' > "$RESULT/ccells.txt"
count "$(wc -l < "$t/near")" "$RESULT/ccells.txt"; grep nfx:DIFF "$RESULT/ccells.txt" | head -40
echo "== C of existing tests; at $SECONDS s"; cd new || exit 1
{ ls vlib/veb/csrf/csrf_test.v vlib/veb/tests/*_test.v; find vlib/v/tests -name '*_test.v' | grep -E 'named_like|collision|same_name|homonym'; ls vlib/v/tests/interfaces/*_test.v vlib/v/tests/generics/*interface*_test.v vlib/v/tests/sumtypes/*generic*_test.v; } 2>/dev/null | awk '!s[$0]++' > "$t/fl"; cd "$root" || exit 1
timeout 240 xargs -P 4 --process-slot-var=SLOT -I{} bash -c 'file {}' < "$t/fl" > "$RESULT/cfiles.txt"
count "$(wc -l < "$t/fl")" "$RESULT/cfiles.txt"; grep DIFF "$RESULT/cfiles.txt" | head -40
# The text that is_or__ai__st expects is wrong: `Ban = int` of main and `int` are two different instances.
regress() { if grep '^REGRESSION' "$RESULT/$1.txt" | grep -v ' is_or__ai__st '; then bad=1; fi; }
cells() { BASEV=$root/$1/von NEWV=$root/$2/von python3 "$M/run.py" "$t/cells" "$3" "$RESULT/$4" "$5"; [ ! -f "$RESULT/$4.txt" ] || cat "$RESULT/$4.txt"; }
for x in 'nlk lock' 'nod nodispatch'; do v=${x% *}; m=${x#* }
  echo "== $m: v6 is the base, $v is new, for each program with another C (REGRESSION = the part is needed); at $SECONDS s"
  grep -E " $v:DIFF " "$RESULT/ccells.txt" | awk '{print $NF}' > "$t/l_$v"; [ ! -s "$t/l_$v" ] || cells new "$v" "$t/l_$v" "$m" 360; done
echo "== forms: master against v6; at $SECONDS s"
grep -E '^new .*__(st|sc|as|en|ar|ge|ai)__st$' "$t/near" | cut -d' ' -f2 > "$t/nf"; cells base new "$t/nf" forms 420; regress forms
echo "== kinds: master against v6, the library's own Ban is not a struct; at $SECONDS s"
ls "$t/cells" | grep -E '^(is|as|ctif)__(st|as|en|ge)__(en|ai|as|ge|su)$' > "$t/lk"; cells base new "$t/lk" kinds 240; regress kinds
echo "end at $SECONDS s"; exit $bad
