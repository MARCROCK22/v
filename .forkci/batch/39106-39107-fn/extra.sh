#!/usr/bin/env bash
# Both compilers on the same files (the ones of new/): the exit code and the generated C, or with CMP_CHECK=1 only the exit code and the
# messages of `-check`. CDIRS in the settings: folders whose tests are compared too. At the end, the time of both for cmd/v.
source new/.forkci/config; root=$PWD; t=$(mktemp -d); unset CI GITHUB_JOB GITHUB_ACTIONS; export VJOBS=1 CMP_CHECK t RESULT; mkdir -p "$RESULT/cdiff"
cp "$BASEV" new/ob; cp "$NEWV" new/on; cd new || exit 1
norm() { sed -E "s#new/o[bn]\b#new/oX#g; s#\b[0-9a-f]{7,40}\b#HASH#g; s#$d/[bn]#DIR#g; s#\./o[bn]\b#./oX#g" "$1"; }
one() { f=$1; k=$(echo "$f" | tr / _); d=$t/w/$k; mkdir -p "$d/b" "$d/n"
  if [ "${CMP_CHECK:-}" = 1 ]; then
    VTMP=$d/b VCACHE=$d/b timeout 120 ./ob -check "$f" > "$d/b.txt" 2>&1; r1=$?; VTMP=$d/n VCACHE=$d/n timeout 120 ./on -check "$f" > "$d/n.txt" 2>&1; r2=$?
  else
    VTMP=$d/b VCACHE=$d/b timeout 170 ./ob -no-parallel -nocache -enable-globals -o "$d/b.c" "$f" > "$d/b.log" 2>&1; r1=$?
    VTMP=$d/n VCACHE=$d/n timeout 170 ./on -no-parallel -nocache -enable-globals -o "$d/n.c" "$f" > "$d/n.log" 2>&1; r2=$?
    for x in b n; do if [ -f "$d/$x.c" ]; then mv "$d/$x.c" "$d/$x.txt"; else mv "$d/$x.log" "$d/$x.txt"; fi; done
  fi
  for x in b n; do norm "$d/$x.txt" > "$d/$x.norm"; done
  r=same; cmp -s "$d/b.norm" "$d/n.norm" || { r=DIFFERENT; diff "$d/b.norm" "$d/n.norm" | head -80 > "$RESULT/cdiff/$k.diff"; }
  [ $r1 = $r2 ] || r=DIFFERENT-RC; echo "$r rc=$r1/$r2 $f"; rm -rf "$d"; }
export -f one norm
{ echo cmd/v; ls examples/*.v cmd/tools/*.v; find ${CDIRS:-vlib/v/tests/consts} -name '*_test.v' | grep -v testdata; } > "$t/list"
timeout 2700 xargs -P 4 -I{} bash -c 'one {}' < "$t/list" | sort > "$RESULT/cdiff.txt"
echo "programs $(wc -l < "$t/list"), done $(wc -l < "$RESULT/cdiff.txt")"; awk '{print $1}' "$RESULT/cdiff.txt" | sort | uniq -c; grep -v '^same' "$RESULT/cdiff.txt" | head -60
echo "--- time for the C of cmd/v, one after the other"
for i in 1 2 3 4 5; do for w in ob on; do s=$(date +%s%N); ./$w -o "$t/time.c" cmd/v > /dev/null 2>&1; echo "$w $(( ($(date +%s%N) - s) / 1000000 ))"; done; done > "$t/times"
for w in ob on; do echo "TIME $w: median $(grep "^$w " "$t/times" | cut -d' ' -f2 | sort -n | sed -n 3p) ms of $(grep "^$w " "$t/times" | cut -d' ' -f2 | sort -n | tr '\n' ' ')"; done
rm -rf "$t"; ! grep -q '^DIFFERENT-RC rc=0/' "$RESULT/cdiff.txt"
