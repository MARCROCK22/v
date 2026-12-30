#!/usr/bin/env bash
# What `v fmt` of both compilers makes of the files with an array or a map type after a bracket, then extra-3905x.sh.
f=$(mktemp -d); export f BASEV NEWV RESULT root0=$PWD
(cd new && grep -rlE '\[(\[|map\[|[A-Za-z0-9_, ]+, *(\[|map\[))' --include='*.v' --include='*.vv' vlib cmd examples | grep -v generic_fn_value_type_args_keep | sort) > "$f/list"
both() { p=$1; k=$(echo "$p" | tr / _); [ -f "$root0/base/$p" ] || exit 0
  (cd "$root0/base" && timeout 60 "$BASEV" fmt "$root0/base/$p") > "$f/$k.b" 2>/dev/null; b=$?
  (cd "$root0/new" && timeout 60 "$NEWV" fmt "$root0/base/$p") > "$f/$k.n" 2>/dev/null; n=$?
  r=same; [ $b = $n ] || r=DIFFERENT-RC; cmp -s "$f/$k.b" "$f/$k.n" || { r=DIFFERENT-FMT; diff "$f/$k.b" "$f/$k.n" | head -20 > "$RESULT/fmtdiff_$k.txt"; }
  echo "$r rc=$b/$n $p"; }
export -f both
echo "--- v fmt of both compilers, $(wc -l < "$f/list") files"
(cd base && "$BASEV" fmt examples/hello_world.v > /dev/null 2>&1); (cd new && "$NEWV" fmt examples/hello_world.v > /dev/null 2>&1)
timeout 600 xargs -P 4 -I{} bash -c 'both {}' < "$f/list" | sort > "$RESULT/fmt-both.txt"
awk '{print $1}' "$RESULT/fmt-both.txt" | sort | uniq -c; grep -v '^same' "$RESULT/fmt-both.txt" | head -40
source new/.forkci/config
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
