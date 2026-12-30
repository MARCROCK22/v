#!/usr/bin/env bash
# #38937: variants of the patch, cost, self-build, C of existing programs, tests near the change (as extra-near.sh).
source new/.forkci/config; noci="env -u GITHUB_JOB -u CI -u GITHUB_ACTIONS"; export VJOBS=4 VTEST_HIDE_OK=1 VTEST_TIMEOUT=600; root=$PWD; t=$(mktemp -d)
probes=$root/new/.forkci/probes; bad=0; export t probes RESULT
echo "--- variants: programs that are right with the patch and wrong with the variant"
run() { # <compiler> <program> : right or WRONG
  d=$(mktemp -d -p "$t"); cp -r "$probes/$2/." "$d/"; c='"$V" $F run .'; [ -f "$d/cmd" ] && c=$(cat "$d/cmd"); mv "$d/expect" "$d.expect"
  (cd "$d" && V=$1 F= VTMP=$d.tmp VCACHE=$d.tmp timeout 120 bash -c "$c" > "$d.out" 2>/dev/null < /dev/null); r=WRONG; cmp -s "$d.out" "$d.expect" && r=right; echo "$r $2"; }
export -f run
ls "$probes" | grep -E '^(both|three|files|smartcast|local|mod_way|own_way|mod_order|mod_only)' > "$t/progs"
f=vlib/v/transform/struct.v; cp "new/$f" "$t/struct.v"
cat > "$t/edit.py" <<'P'
import sys
p, old, new = sys.argv[1:]; s = open(p).read(); assert s.count(old) == 1, 'nothing or too much to change'; open(p, 'w').write(s.replace(old, new))
P
variant() { # <name> <old text> <new text>
  cp "$t/struct.v" "new/$f"; python3 "$t/edit.py" "new/$f" "$2" "$3" || return
  (cd new && $noci "$NEWV" -o "mut_$1" cmd/v) > "$t/build.log" 2>&1 || { echo "VARIANT $1: not built"; tail -5 "$t/build.log"; return; }
  xargs -P 4 -I{} bash -c "run '$root/new/mut_$1' '{}'" < "$t/progs" | sort > "$RESULT/variant_$1.txt"
  echo "VARIANT $1: $(grep -c ^right "$RESULT/variant_$1.txt") right, $(grep -c ^WRONG "$RESULT/variant_$1.txt") wrong. Different from the patch:"
  comm -13 "$RESULT/variant_patch.txt" "$RESULT/variant_$1.txt" | head -60; }
xargs -P 4 -I{} bash -c "run '$NEWV' '{}'" < "$t/progs" | sort > "$RESULT/variant_patch.txt"
echo "PATCH: $(grep -c ^right "$RESULT/variant_patch.txt") right, $(grep -c ^WRONG "$RESULT/variant_patch.txt") wrong"
variant no_checker_scope 'switch_checker_scope := !is_generic' 'switch_checker_scope := false && !is_generic'
variant no_smartcast_clear 't.smartcast_stack.clear()' ''
variant always_lower 'if !imported_decl || is_generic' 'if true || !imported_decl || is_generic'
cp "$t/struct.v" "new/$f"
echo "--- cost: cmd/v to C, seconds and KB"
cd new; cp "$BASEV" ob; cp "$NEWV" on
for i in 1 2 3; do for c in ob on mut_always_lower; do [ -x $c ] || continue
  VTMP=$t/c VCACHE=$t/c /usr/bin/time -f "COST $c %e s %M KB" $noci ./$c -nocache -o "$t/$c.c" cmd/v 2>&1 | grep COST; done; done
for c in ob on mut_always_lower; do [ -f "$t/$c.c" ] && echo "CSIZE $c $(wc -c < "$t/$c.c")"; done
echo "--- self-build"
if $noci ./on -o v2 cmd/v && ./v2 run examples/hello_world.v && $noci ./v2 -o v3 cmd/v && ./v3 run examples/hello_world.v; then echo "SELFBUILD ok"; else echo "SELFBUILD FAILED"; bad=1; fi
echo "--- C of existing programs, both compilers on the same files, without the version and the path of the compiler"
mkdir -p "$RESULT/cdiff"
one() { f=$1; k=$(echo "$f" | tr / _); d=$t/w/$k; mkdir -p "$d/b" "$d/n"
  VTMP=$d/b VCACHE=$d/b timeout 120 ./ob -no-parallel -nocache -o "$d/b.c" "$f" > "$d/b.log" 2>&1; r1=$?
  VTMP=$d/n VCACHE=$d/n timeout 120 ./on -no-parallel -nocache -o "$d/n.c" "$f" > "$d/n.log" 2>&1; r2=$?
  for x in b n; do [ ! -f "$d/$x.c" ] || sed -E -i "s#new/o[bn]\b#new/oX#g; s#\b[0-9a-f]{7,40}\b#HASH#g; s#$d/$x#DIR#g" "$d/$x.c"; done
  r=same; [ $r1 = $r2 ] || r=DIFFERENT-RC
  if [ $r1 = 0 ] && [ $r2 = 0 ] && ! cmp -s "$d/b.c" "$d/n.c"; then r=DIFFERENT-C; diff "$d/b.c" "$d/n.c" | head -60 > "$RESULT/cdiff/$k.diff"; fi
  echo "$r rc=$r1/$r2 $f"; [ $r1 = $r2 ] || tail -5 "$d/n.log" > "$RESULT/cdiff/$k.err"; : > "$d/b.c"; : > "$d/n.c"; }
export -f one
{ echo cmd/v; ls examples/*.v cmd/tools/*.v; find $CDIRS -name '*_test.v' | grep -v testdata; } > "$t/list"
timeout 420 xargs -P 4 -I{} bash -c 'one {}' < "$t/list" | sort > "$RESULT/cdiff.txt"
echo "programs $(wc -l < "$t/list") done $(wc -l < "$RESULT/cdiff.txt")"; awk '{print $1}' "$RESULT/cdiff.txt" | sort | uniq -c; grep -v '^same' "$RESULT/cdiff.txt" | head -60; cd "$root"
echo "--- near"
export VTEST_FAILED_LIST=$RESULT/near-failed.txt; : > "$VTEST_FAILED_LIST"
(cd new && $noci timeout 1500 "$NEWV" -silent test $NEAR > "$RESULT/near.log" 2>&1; echo "NEAR rc=$?: $NEAR"; grep -a Summary "$RESULT/near.log" | tail -1)
sort -u "$VTEST_FAILED_LIST" > near-list; unset VTEST_FAILED_LIST
while read -r f; do [ -n "$f" ] || continue; f="vlib/${f#*vlib/}"
  (cd new && $noci timeout 600 "$NEWV" -silent test "$f") > "$RESULT/near.new.log" 2>&1; rn=$?; rb=absent
  [ ! -f "base/$f" ] || { (cd base && $noci timeout 600 "$BASEV" -silent test "$f") > "$RESULT/near.base.log" 2>&1; rb=$?; }
  k=NEW; [ $rn = 0 ] && k=ONCE; [ $rn != 0 ] && [ "$rb" != 0 ] && [ "$rb" != absent ] && k=PREEXISTING; [ $k = NEW ] && bad=1
  echo "NEAR-FAIL-$k new=$rn base=$rb $f"; grep -aE 'assert|error:|panic' "$RESULT/near.new.log" | head -3 | cut -c1-220; done < near-list
exit $bad
