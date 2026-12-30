#!/usr/bin/env bash
# 36118 v7 against v6 and v4: the unit tests, the C (must differ only for function arguments), and all programs of the reviewer with v4.
source new/.forkci/config; noci="env -u GITHUB_JOB -u CI -u GITHUB_ACTIONS"; export VJOBS=4 VTEST_HIDE_OK=1 VTEST_TIMEOUT=600
root=$PWD; P=$root/new/.forkci/probes; t=$(mktemp -d); bad=0; export root t noci RESULT
echo "== compilers: new = v7, v6, v4, ncm = v7 without the comparison, nar = v7 without the lock of the arguments"
for x in v6 v4 ncm nar; do cp -a new "$x" && (cd "$x" && python3 "$P/zz_v7/parts7.py" "$x") || { echo "part $x not made"; exit 1; }; done
build() { o=-O0; case $1 in new|v6) o=-O1;; esac; mkdir -p "$t/b_$1"; cd "$root/$1" && VTMP=$t/b_$1 VCACHE=$t/b_$1 $noci ./v -cc gcc -cflags $o -o von cmd/v > "$t/b_$1.log" 2>&1; }
export -f build; printf '%s\n' new v6 v4 ncm nar | xargs -P 4 -I{} bash -c 'build {}'
for x in new v6 v4 ncm nar; do [ -x "$x/von" ] || { echo "$x not built: $(tail -3 "$t/b_$x.log")"; exit 1; }; done
echo "== unit tests: new must pass, ncm must fail in both, nar in the second; at $SECONDS s"
f=vlib/v/transform/value_storage_test.v
for x in new ncm nar; do mkdir -p "$t/w_$x"; (cd "$x" && VTMP=$t/w_$x VCACHE=$t/w_$x $noci timeout 400 ./von -silent test "$f") > "$t/o" 2>&1; r=$?; echo "TEST $x rc=$r $f"
  [ $r = 0 ] || grep -aE 'assert|error|panic|value|fn test_' "$t/o" | head -12
  if [ $x = new ]; then [ $r = 0 ] || bad=1; else [ $r != 0 ] || { echo "$x passes: the unit tests do not need this part"; bad=1; }; fi; done
echo "== the programs of the reviewer without the controls, and the new ones; at $SECONDS s"
(cd "$P" && ls -d */) | tr -d / | grep -vE '^zz_|^fn' > "$t/names"
while read -r p; do [ ! -f "$P/$p/expect" ] || case $p in *_ctl) ;; *) echo "$p";; esac; done < "$t/names" > "$t/l1"
(cd "$P" && ls -d fn*/ sum_is_fn*/ sum_if_fn*/ sum_as_fn*/ sum_match_fn*/) | tr -d / > "$t/l2"
r7() { python3 "$P/zz_v7/run7.py" "$P" "$1" "$RESULT/$2.txt" "$3" "$4" "${@:5}" || bad=1; cat "$RESULT/$2.txt"; }
B="base=$root/base/v v4=$root/v4/von v6=$root/v6/von new=$root/new/von"
r7 "$t/l2" functions 420 'default|-cc gcc|-no-parallel' $B "ncm=$root/ncm/von" "nar=$root/nar/von"
echo "== the rest; at $SECONDS s"; r7 "$t/l1" reviewer 600 'default|-no-parallel' $B
python3 "$P/zz_v5/gen_v5.py" "$t/cells" | grep -E '^(new|old) ' > "$t/near" || { echo "PROGRAMS NOT MADE"; exit 1; }
# cmpn <name> <folder> <file or .> : C of new and of v6; prints `C same|DIFF rc=<rc of new> <name>`.
cmpn() { n=$1; k=$(echo "$n" | tr / _); d=$t/s$SLOT; mkdir -p "$d"
  for x in new v6; do mkdir -p "$d/$x"; (cd "$2" && VTMP=$d/$x VCACHE=$d/$x $noci timeout 100 "$root/$x/von" -no-parallel -nocache -o "$d/$x.c" "$3" > "$d/$x.log" 2>&1); echo "rc=$?" > "$d/$x.txt"
    if [ -f "$d/$x.c" ]; then cat "$d/$x.c" >> "$d/$x.txt"; rm -f "$d/$x.c"; else cat "$d/$x.log" >> "$d/$x.txt"; fi
    sed -E -i "s#$d/$x#DIR#g; s#$root/(new|v6)/#/X/#g; s#\"/X/(von|v)\"#\"/X/V\"#g; s#(\"[^\"]*(/X/|DIR)[^\"]*\", )[0-9]+#\1N#g; s#__discard_[0-9]+_#__discard_H_#g; s#\b[0-9a-f]{7,40}\b#HASH#g" "$d/$x.txt"; done
  r=same; cmp -s "$d/new.txt" "$d/v6.txt" || { r=DIFF; diff "$d/v6.txt" "$d/new.txt" 2>/dev/null | head -60 > "$RESULT/cdiff/$k.diff"; }
  echo "C $r $(head -1 "$d/new.txt") $n"; }
cell() { cmpn "$1" "$t/cells/$1/c" .; }
file() { cmpn "$1" "$root/new" "$1"; }
export -f cmpn cell file; mkdir -p "$RESULT/cdiff"
count() { echo "listed $1, done $(wc -l < "$2"): $(cut -d' ' -f2,3 "$2" | sort | uniq -c | tr '\n' ';')"; grep '^C DIFF' "$2" | head -40; }
echo "== C of the matrix programs; at $SECONDS s"
cut -d' ' -f2 "$t/near" | timeout 400 xargs -P 4 --process-slot-var=SLOT -I{} bash -c 'cell {}' > "$RESULT/ccells.txt"; count "$(wc -l < "$t/near")" "$RESULT/ccells.txt"
echo "== C of existing tests; at $SECONDS s"; cd new || exit 1
{ find vlib/v/tests -name '*_test.v' | grep -E 'named_like|collision|same_name|homonym|fn_type|closure|anon_fn|callback'; ls vlib/v/tests/interfaces/*_test.v vlib/v/tests/generics/*interface*_test.v vlib/v/tests/sumtypes/*_test.v; } 2>/dev/null | awk '!s[$0]++' > "$t/fl"; cd "$root" || exit 1
timeout 300 xargs -P 4 --process-slot-var=SLOT -I{} bash -c 'file {}' < "$t/fl" > "$RESULT/cfiles.txt"; count "$(wc -l < "$t/fl")" "$RESULT/cfiles.txt"
echo "end at $SECONDS s"; exit $bad
