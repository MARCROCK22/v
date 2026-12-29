# extra2.sh : the C that both compilers generate from one source tree, and what a compile costs.
[ "${RUNNER_OS:-Linux}" = Windows ] && exit 0
export VTMP=$PWD/xt VCACHE=$PWD/xc RESULT; mkdir -p "$VTMP" "$VCACHE" "$RESULT/c"
o=$RESULT/extra-c.txt; : > "$o"
cp "$NEWV" base/v_patched; cp "$BASEV" base/v_base; cd base
cmpc() { # <args of one compile> : in its own folder, so that many can run at once
  k=$(echo "$*" | tr -c 'A-Za-z0-9\n' _); d=$VTMP/$k; mkdir -p "$d"
  for w in base patched; do VTMP=$d timeout 300 ./v_$w -nocache -o "$d/$w.c" "$@" > "$d/$w.log" 2>&1; echo $? > "$d/$w.rc"; sed -i "s/v_$w/v_X/g; s/$w\.c/X.c/g" "$d/$w.c" 2>/dev/null; done
  if ! cmp -s "$d/base.rc" "$d/patched.rc"; then echo "C RC-DIFFERS $* $(cat "$d/base.rc") $(cat "$d/patched.rc") $(tail -3 "$d/patched.log")"
  elif [ "$(cat "$d/base.rc")" != 0 ]; then echo "C not-built $*"
  elif cmp -s "$d/base.c" "$d/patched.c"; then echo "C same $* $(wc -c < "$d/base.c")"
  else echo "C DIFFERENT $* lines=$(diff "$d/base.c" "$d/patched.c" | grep -c '^[<>]')"; diff "$d/base.c" "$d/patched.c" | head -400 | cut -c1-600 > "$RESULT/c/$k.diff"; fi
  rm -f "$d/base.c" "$d/patched.c"
}
export -f cmpc
{ printf '%s\n' cmd/v '-no-parallel cmd/v' cmd/tools/vdoc '-no-parallel cmd/tools/vdoc' cmd/tools/vfmt.v '-no-parallel cmd/tools/vfmt.v'
  ls cmd/tools/*.v examples/*.v | grep -v vfmt.v | sed 's/^/-no-parallel /'; } | xargs -P 4 -I{} bash -c 'cmpc {}' >> "$o"
grep -v 'C same' "$o"; grep 'cmd/v \|vdoc\|vfmt' "$o"
echo "same: $(grep -c 'C same' "$o"), different: $(grep -c 'C DIFF' "$o"), rc differs: $(grep -c 'RC-DIFF' "$o"), not built by both: $(grep -c 'not-built' "$o")" | tee -a "$o"
# cost: user time of one compile of cmd/v to C, both compilers in turn, with nothing else running
TIMEFORMAT='%U'
for i in 1 2 3 4 5 6 7 8; do for w in base patched; do t=$( { time ./v_$w -nocache -no-parallel -o "$VTMP/t.c" cmd/v >/dev/null 2>&1; } 2>&1 ); echo "$w $t"; done; done > "$RESULT/times.txt"
for w in base patched; do grep "^$w " "$RESULT/times.txt" | sort -k2 -n | awk -v w=$w '{a[NR]=$2; s+=$2} END{printf "TIME %s min %.3f median %.3f mean %.3f (n=%d)\n", w, a[1], a[int((NR+1)/2)], s/NR, NR}'; done | tee -a "$o"
exit 0
