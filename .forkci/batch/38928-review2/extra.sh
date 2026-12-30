#!/usr/bin/env bash
SUITES='vlib/v/markused vlib/v/transform vlib/v/tests/structs vlib/v/tests/sumtypes vlib/v/tests/options vlib/v/tests/consts vlib/v/tests/skip_unused'
CDIRS='vlib/v/tests/structs vlib/v/tests/sumtypes vlib/v/tests/consts vlib/x/json2 vlib/toml vlib/net/html vlib/orm vlib/time'
# Common part of the checks of #38928 and #38929: self-build, suites, C of existing programs, cost. Needs SUITES and CDIRS.
root=$PWD; t=$(mktemp -d); unset CI GITHUB_JOB GITHUB_ACTIONS; export VJOBS=4
cp "$BASEV" new/ob; cp "$NEWV" new/on; cd new
echo "--- self-build"
./on -o v2 cmd/v && ./v2 version && ./v2 run examples/hello_world.v && ./v2 -o v3 cmd/v && ./v3 run examples/hello_world.v && echo "SELFBUILD ok" || echo "SELFBUILD FAILED"
echo "--- C of existing programs, both compilers on the same files"
export t RESULT; mkdir -p "$RESULT/cdiff"
one() { f=$1; k=$(echo "$f" | tr / _); d=$t/w/$k; mkdir -p "$d/b" "$d/n"
  VTMP=$d/b VCACHE=$d/b timeout 170 ./ob -no-parallel -nocache -o "$d/b.c" "$f" > "$d/b.log" 2>&1; r1=$?
  VTMP=$d/n VCACHE=$d/n timeout 170 ./on -no-parallel -nocache -o "$d/n.c" "$f" > "$d/n.log" 2>&1; r2=$?
  for x in b n; do [ ! -f "$d/$x.c" ] || sed -E -i "s#new/o[bn]\b#new/oX#g; s#\b[0-9a-f]{7,40}\b#HASH#g; s#$d/$x#DIR#g" "$d/$x.c"; done
  r=same; [ $r1 = $r2 ] || r=DIFFERENT-RC
  if [ $r1 = 0 ] && [ $r2 = 0 ] && ! cmp -s "$d/b.c" "$d/n.c"; then r=DIFFERENT-C; diff "$d/b.c" "$d/n.c" | head -80 > "$RESULT/cdiff/$k.diff"; fi
  echo "$r rc=$r1/$r2 $f"; [ $r1 = $r2 ] || tail -5 "$d/n.log" > "$RESULT/cdiff/$k.err"; rm -f "$d/b.c" "$d/n.c"; }
export -f one
{ echo cmd/v; ls examples/*.v cmd/tools/*.v; find $CDIRS -name '*_test.v' | grep -v testdata; } > "$t/list"
timeout 700 xargs -P 4 -I{} bash -c 'one {}' < "$t/list" | sort > "$RESULT/cdiff.txt"
echo "programs $(wc -l < "$t/list") done $(wc -l < "$RESULT/cdiff.txt")"; awk '{print $1}' "$RESULT/cdiff.txt" | sort | uniq -c; grep -v '^same' "$RESULT/cdiff.txt" | head -40; grep ' cmd/v$' "$RESULT/cdiff.txt"
echo "--- suites"
VTEST_HIDE_OK=1 timeout 1500 ./on -silent test $SUITES > "$RESULT/suites.log" 2>&1; echo "SUITES rc=$?"; tail -3 "$RESULT/suites.log"
grep -aoE 'vlib/[A-Za-z0-9_/.]*_test(\.c)?\.v' "$RESULT/suites.log" | sort -u > "$t/failed"; echo "failed files: $(wc -l < "$t/failed")"
while read -r f; do for c in ob on; do timeout 600 ./$c -silent test "$f" > "$t/$c.log" 2>&1; echo "ALONE $c rc=$? $f"; grep -aE 'assert|error:|panic' "$t/$c.log" | head -2 | cut -c1-200; done; done < <(head -25 "$t/failed")
exit 0
