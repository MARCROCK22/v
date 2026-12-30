#!/usr/bin/env bash
SUITES='vlib/v/gen/c vlib/v/eval vlib/v/modulecache vlib/os vlib/v/gen/fastc/collections_enum_print_test.v vlib/v/gen/fastc/comptime_and_enum_keywords_test.v vlib/v/gen/fastc/empty_enum_literal_tinycc_test.v vlib/v/gen/fastc/fixed_array_enum_init_test.v vlib/v/compiler_tests/comptime_review_round4_test.v vlib/v/compiler_tests/post_merge_review_fixes_test.v vlib/v/compiler_tests/review_cgen_regressions_test.v vlib/v/compiler_tests/default_clone_imported_enum_test.v vlib/v/compiler_tests/enum_backing_type_c_abi_test.v vlib/v/compiler_tests/enum_from_arity_test.v vlib/v/compiler_tests/enum_match_return_checker_test.v vlib/v/compiler_tests/flag_enum_mut_receiver_checker_test.v vlib/v/compiler_tests/imported_enum_struct_default_array_test.v vlib/v/compiler_tests/root_submodule_enum_codegen_test.v'
CDIRS='vlib/v/tests/enums vlib/v/tests/c_enums vlib/v/tests/consts vlib/v/tests/comptime vlib/v/tests/flag_enum_module_zero vlib/v/tests/enum_from_string_in_different_mods vlib/os vlib/time vlib/net/http'
# Checks of #38938: self-build, C of existing programs, suites near the change, compile time of large enums.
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
VTEST_HIDE_OK=1 timeout 2400 ./on -silent test $SUITES > "$RESULT/suites.log" 2>&1; echo "SUITES rc=$?"; tail -3 "$RESULT/suites.log"
grep -aoE 'vlib/[A-Za-z0-9_/.]*_test(\.c)?\.v' "$RESULT/suites.log" | sort -u > "$t/failed"; echo "failed files: $(wc -l < "$t/failed")"
while read -r f; do for c in ob on; do timeout 600 ./$c -silent test "$f" > "$t/$c.log" 2>&1; echo "ALONE $c rc=$? $f"; grep -aE 'assert|error:|panic' "$t/$c.log" | head -2 | cut -c1-200; done; done < <(head -25 "$t/failed")
echo "--- compile time of an enum with 3000 values from constants of another file (own) and of another module (mod)"
mkdir -p "$t/own" "$t/mod/m"; echo "Module { name: 'big' }" > "$t/mod/v.mod"
{ echo "module main"; seq 1 3000 | sed 's/.*/const c& = u64(&) * 2 + 1/'; } > "$t/own/consts.v"
{ echo "module main"; echo; echo "enum Big as u64 {"; seq 1 3000 | sed 's/.*/\tv& = c&/'; echo "}"; echo; echo "fn main() { println(u64(Big.v3000)) }"; } > "$t/own/main.v"
{ echo "module m"; seq 1 3000 | sed 's/.*/pub const c& = u64(\&) * 2 + 1/' | sed -E 's/c([0-9]+) = u64\(&\)/c\1 = u64(\1)/'; } > "$t/mod/m/m.v"
{ echo "import m"; echo; echo "enum Big as u64 {"; seq 1 3000 | sed 's/.*/\tv& = m.c&/'; echo "}"; echo; echo "fn main() { println(u64(Big.v3000)) }"; } > "$t/mod/main.v"
for k in own mod; do for c in ob on; do best=999999; for i in 1 2 3; do s=$(date +%s%N); timeout 170 ./$c -nocache -o "$t/$k.$c.c" "$t/$k" > "$t/$k.$c.log" 2>&1; rc=$?; e=$(( ($(date +%s%N) - s) / 1000000 )); [ $e -lt $best ] && best=$e; done; echo "TIME $k $c rc=$rc best of 3: $best ms"; [ $rc = 0 ] || tail -3 "$t/$k.$c.log"; done; done
exit 0
