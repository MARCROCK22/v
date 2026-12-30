#!/usr/bin/env bash
# The tests near the change (NEAR in the settings) with the patched compiler; each failure runs again alone with both.
source new/.forkci/config; noci="env -u GITHUB_JOB -u CI -u GITHUB_ACTIONS"; export VJOBS=4 VTEST_HIDE_OK=1 VTEST_TIMEOUT=600
export VTEST_FAILED_LIST=$RESULT/near-failed.txt; : > "$VTEST_FAILED_LIST"
(cd new && $noci timeout 2400 "$NEWV" -silent test $NEAR > "$RESULT/near.log" 2>&1; echo "NEAR rc=$?: $NEAR"; grep -a Summary "$RESULT/near.log" | tail -1)
sort -u "$VTEST_FAILED_LIST" > near-list; unset VTEST_FAILED_LIST; bad=0
while read -r f; do [ -n "$f" ] || continue; f="vlib/${f#*vlib/}"
  (cd new && $noci timeout 600 "$NEWV" -silent test "$f") > "$RESULT/near.new.log" 2>&1; rn=$?; rb=absent
  [ ! -f "base/$f" ] || { (cd base && $noci timeout 600 "$BASEV" -silent test "$f") > "$RESULT/near.base.log" 2>&1; rb=$?; }
  k=NEW; [ $rn = 0 ] && k=ONCE; [ $rn != 0 ] && [ "$rb" != 0 ] && [ "$rb" != absent ] && k=PREEXISTING; [ $k = NEW ] && bad=1
  echo "NEAR-FAIL-$k new=$rn base=$rb $f"; grep -aE 'assert|error:|panic' "$RESULT/near.new.log" | head -3 | cut -c1-220; done < near-list
# Second part: is there a hang of `-autofree` on the base too? The same program many times with both compilers; stacks of each hang.
root=$PWD; t=$(mktemp -d); unset CI GITHUB_JOB GITHUB_ACTIONS; export t root RESULT BASEV NEWV; P=$root/new/.forkci/probes; export P
echo "--- repeated: e_index_print -autofree"; command -v gdb > /dev/null || timeout 120 sudo apt-get install -y gdb > /dev/null 2>&1
kids() { for k in $(pgrep -P "$1"); do echo "$k"; kids "$k"; done; }; export -f kids
again() { c=$1 i=$2; v=$BASEV; [ $c = new ] && v=$NEWV; d=$t/h/$c$i; mkdir -p "$d/tmp"; cp "$P/e_index_print/main.v" "$d/"; cd "$d" || return
  VTMP=$d/tmp VCACHE=$d/tmp timeout -k 5 90 "$v" -autofree run . > out 2> err & p=$!
  for s in $(seq 50); do sleep 1; kill -0 $p 2> /dev/null || break; done
  if kill -0 $p 2> /dev/null; then { echo "HANG $c $i"; q=$(kids $p); ps -o pid,ppid,stat,nlwp,wchan:24,etimes,time,args -p $q | cut -c1-200
    for q in $q; do echo "== $q $(tr '\0' ' ' < /proc/$q/cmdline | cut -c1-160)"; timeout 30 sudo gdb -p $q -batch -ex 'thread apply all bt 14' 2> /dev/null | grep -aE '^(Thread|#)' | cut -c1-170 | head -90; done; } > "$RESULT/hang-$c$i.txt" 2>&1; fi
  wait $p; r=$?; echo "$c rc=$r out=$(wc -l < out)"; rm -rf "$d"; }
export -f again
for i in $(seq 60); do echo "base $i"; echo "new $i"; done | timeout 900 xargs -P 4 -I{} bash -c 'again {}' | sort | uniq -c
for f in "$RESULT"/hang-*.txt; do [ -e "$f" ] && { echo "##### $f" | sed "s#$RESULT/##"; head -70 "$f"; } done | head -200
# Third part: the generated C must stay the same when no such value is printed. Both compilers have the same file name, and the commit is masked.
cd new || exit 1; mkdir -p "$RESULT/cdiff"; rev() { git -C "$root/$1" rev-parse HEAD | cut -c1-7; }; rb=$(rev base); rn=$(rev new); export rb rn
one() { f=$1; k=$(echo "$f" | tr / _); d=$t/w/$k; mkdir -p "$d/b" "$d/n"
  VTMP=$d/b VCACHE=$d/b timeout 150 "$BASEV" -no-parallel -nocache -o "$d/b.c" "$f" > /dev/null 2>&1; r1=$?
  VTMP=$d/n VCACHE=$d/n timeout 150 "$NEWV" -no-parallel -nocache -o "$d/n.c" "$f" > "$d/n.log" 2>&1; r2=$?
  sed -i -e "s#$BASEV#VEXE#g; s#$root/base#ROOT#g; s#$rb#REV#g" "$d/b.c" 2> /dev/null; sed -i -e "s#$NEWV#VEXE#g; s#$root/new#ROOT#g; s#$rn#REV#g" "$d/n.c" 2> /dev/null
  r=same; [ $r1 = $r2 ] || r=DIFFERENT-RC; [ $r1$r2 = 00 ] && ! cmp -s "$d/b.c" "$d/n.c" && { r=DIFFERENT-C; diff "$d/b.c" "$d/n.c" > "$d/diff"; head -60 "$d/diff" > "$RESULT/cdiff/$k.diff"; r="$r $(grep -c '^[<>]' "$d/diff")"; }
  echo "$r rc=$r1/$r2 $f"; rm -rf "$d"; }
export -f one
{ echo cmd/v; ls vlib/v/tests/aliases/*_test.v vlib/v/tests/builtin_maps/*_test.v vlib/v/tests/closures/*_test.v | sort -R --random-source=<(yes) | head -45; } | timeout 480 xargs -P 4 -I{} bash -c 'one {}' | sort > "$RESULT/cdiff.txt"
echo "--- generated C"; awk '{print $1}' "$RESULT/cdiff.txt" | sort | uniq -c; grep -v '^same' "$RESULT/cdiff.txt" | head -40
echo "--- memory: address and leak sanitizers"
mem() { read -r p m <<< "$1"; for c in "$BASEV" "$NEWV"; do n=base; [ "$c" = "$NEWV" ] && n=new; o=$t/$p$m$n; VTMP=$o.d VCACHE=$o.d; export VTMP VCACHE; mkdir -p "$o.d"
  timeout 150 "$c" $m -cc gcc -cflags '-fsanitize=address -g' -o "$o" "$P/$p" > "$o.log" 2>&1 || { echo "MEM $p $m $n BUILD-FAILED $(grep -a error: "$o.log" | head -1 | cut -c1-160)"; continue; }
  timeout 60 "$o" > /dev/null 2> "$o.err"; echo "MEM $p $m $n rc=$? $(grep -aoE 'ERROR: AddressSanitizer: [a-z-]+|SUMMARY: .*' "$o.err" | tr '\n' ' ' | cut -c1-170)"; done; }
export -f mem
{ for p in println_branch guards loops closures params generic_id methods_map forms_call; do echo "$p -autofree"; done; echo "forms_call -ownership"; echo "generic_tag -ownership"; } | timeout 480 xargs -P 4 -I{} bash -c 'mem "{}"' | sort
exit $bad
