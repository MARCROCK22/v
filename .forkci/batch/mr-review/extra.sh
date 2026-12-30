#!/usr/bin/env bash
# Review of the fix for the multiple return types of cached modules. Three compilers: src (master), fix (master with the
# patch) and pre (the commit before b71afac25e, which brought the bug), to tell old bugs from new ones.
set -uo pipefail
root=$PWD; mkdir -p "$RESULT/logs"; o=$RESULT/summary-mr-review.txt; P=$root/new/.forkci/probes
getv() { # <dir> <commit> : a checkout of vlang/v with a compiler of its own
  mkdir "$1" && ( cd "$1" && git init -q && git fetch -q --depth 1 https://github.com/vlang/v "$2" && git checkout -q FETCH_HEAD && tar -xf "$root/dl/base.tar" && ./v -o vn cmd/v && mv -f vn v && ./v version ); }
sub() { cp -r --reflink=auto "$1" "$2" && ( cd "$2" && git apply --whitespace=nowarn "$3" && ./v -o vn cmd/v > build.log 2>&1 && mv -f vn v || { echo "$2: BUILD FAILED"; tail -20 build.log; exit 1; } ); }
sed '1,/^#PATCHES$/d' "$0" | base64 -d > mr.patch
getv pre b27fa4f858bb36ecc48e1b84e522c33e62c11e39 & getv src f1fce301ec8c198f7ba461e854c2ce459ca15026 || exit 1
wait; [ -x pre/v ] || { echo "pre: BUILD FAILED"; exit 1; }
sub src fix "$root/mr.patch" || exit 1

# R <program> [<flags>] <mode> <compiler>: both states of a program with a new cache.
# strict: `v F -no-retry-compilation -show-timings -o prog .`, plain: `v F run .` as a user types it.
one() {
  d=$1; mode=$2; p=$3; F=$4; n=$p-$mode-$(echo "$F" | tr -dc 'a-z0-9')-$d; t=$root/w/$n; mkdir -p "$t/src" "$t/tmp"; cp -r "$P/$p/1/." "$t/src/"
  v() { env -u GITHUB_JOB -u CI -u GITHUB_ACTIONS VTMP="$t/tmp" V3CACHE="$t/tmp/cache" ${TRACE:+V3_CACHE_TRACE=1} timeout -k 5 170 "$root/$d/v" $F "$@"; }
  build() { # <state> : sets rc, writes out and log
    cd "$t/src"; rm -f "$t/prog" "$t/out"
    case $mode-$p in
    strict-24*) TRACE=1 v -no-retry-compilation -show-timings -shared -o "$t/prog.so" . > "$t/log$1" 2>&1; rc=$?;;
    plain-24*) v -shared -o "$t/prog.so" . > "$t/log$1" 2>&1; rc=$?;;
    strict-*) f=.; [ -f main_test.v ] && f=main_test.v
      TRACE=1 v -no-retry-compilation -show-timings -o "$t/prog" $f > "$t/log$1" 2>&1; rc=$?; [ $rc = 0 ] && { timeout 20 "$t/prog" > "$t/out" 2>&1; rc=$?; };;
    plain-20*) v test . > "$t/log$1" 2>&1; rc=$?;;
    *) v run . > "$t/out" 2> "$t/log$1"; rc=$?;;
    esac; }
  build 1; r1=$rc; cp -r "$P/$p/2/." "$t/src/"; build 2; r2=$rc
  right=-; [ -n "$(tr -d '\n' < "$P/$p/expect")" ] && { right=WRONG; cmp -s "$P/$p/expect" "$t/out" && right=right; }
  L=$t/log2; [ "$r1" = 0 ] || L=$t/log1
  echo "R $p [$F] $mode $d: first rc=$r1, second rc=$r2 $right; unknown types $(grep -c 'unknown type name' "$L"), tables $(grep -c 'V compiler benchmark' "$L"), $(grep 'parsed .vh files' "$L" | tail -1 | tr -s ' '),$(grep 'parsed .v files' "$L" | tail -1 | tr -s ' '), fallbacks $(grep -cE 'cache fallback|discarding them and retrying|could not compile' "$L")$([ "$r1$r2" = 00 ] || echo "; $(grep -m1 -E 'error|panic' "$L" | sed "s#$root#ROOT#g" | cut -c1-330)")" > "$root/w/$n.txt"
  if [ "$r1$r2" != 00 ] || [ "$right" = WRONG ] || [ "$p" = 01_steps ]; then { head -c 6000 "$L"; echo; echo "--- out"; head -c 600 "$t/out"; } 2>/dev/null | sed "s#$root#ROOT#g" > "$RESULT/logs/$n.log"; fi
  cd "$root"; rm -rf "$t"
}
export -f one; export root P RESULT; mkdir -p w
{ for p in $(ls "$P"); do for m in strict plain; do for d in pre src fix; do printf '%s\0%s\0%s\0%s\0' $d $m "$p" '-cc gcc'; done; done; done
  for p in 01_steps 02_box_unused 07_result_option 12_same_name_in_main 15_kinds_of_types 19_modules_of_vlib; do for d in src fix; do
    for F in '-cc clang' '-cc gcc -no-parallel' '' '-cc tcc' '-cc gcc -gc none'; do printf '%s\0%s\0%s\0%s\0' $d strict "$p" "$F"; done; done; done
  for d in src fix; do printf '%s\0%s\0%s\0%s\0' $d plain 01_steps '-cc gcc -prod' $d plain 01_steps ''  $d plain 01_steps '-cc clang'; done
} | xargs -0 -P 4 -n 4 bash -c 'one "$@"' _
cat w/*.txt | LC_ALL=C sort | tee "$o"

# A small test of the bug. The first program must not print a literal only: such a program does not use the module cache.
for d in src fix; do cat > $d/vlib/v/tests/module_cache_new_module_test.v <<'EOF'
import os
import v.tests.testdata.module_cache_helpers { module_cache_no_gc_flags, module_objects, new_project, pin_module_cache }

fn build(root string, main_file string) {
	flags := ['-cc', 'cc', ...module_cache_no_gc_flags(), '-no-retry-compilation']
	res := os.exec([@VEXE, ...flags, '-o', os.join_path(root, 'program'), main_file])
	assert res.exit_code == 0, res.output
}

// The object of a new module also declares the functions of cached modules that the program
// does not use, so it needs the C types of their multiple return values.
fn test_new_module_compiles_beside_cached_modules() {
	$if !linux && !macos {
		return
	}
	root := new_project('module_cache_new_module')
	saved := pin_module_cache(os.join_path(root, 'cache'))
	defer {
		for env in saved { env.restore() }
		os.rmdir_all(root) or {}
	}
	main_file := os.join_path(root, 'main.v')
	// A program that only prints a literal does not use the module cache.
	os.write_file(main_file, "fn main() { println('first'.len) }\n")!
	build(root, main_file)
	assert module_objects(root).any(os.file_name(it).starts_with('builtin_'))
	os.mkdir_all(os.join_path(root, 'answers'))!
	os.write_file(os.join_path(root, 'answers', 'answers.v'), 'module answers
pub fn answer() int { return 42 }
')!
	os.write_file(main_file, 'import answers
fn main() { println(answers.answer()) }
')!
	build(root, main_file)
	assert module_objects(root).any(os.file_name(it).starts_with('answers_'))
	res := os.exec([os.join_path(root, 'program')])
	assert res.exit_code == 0, res.output
	assert res.output.trim_space() == '42'
}
EOF
done

# The new test, and the tests that are red with the fix too: were they red before b71afac25e, and with the same message?
t1() { d=$1; f=$2; n=$(echo "$d-$f" | tr '/' '_'); mkdir -p "$root/tmp-t-$n"; ( cd "$d" && env -u GITHUB_JOB -u CI -u GITHUB_ACTIONS VTMP="$root/tmp-t-$n" V3CACHE="$root/tmp-t-$n/cache" timeout 900 ./v test "$f" > "$RESULT/logs/$n.log" 2>&1
  echo "TEST $d rc=$? $f: $(grep -oE '_test\.v:[0-9]+: fn [a-z_0-9]*' "$RESULT/logs/$n.log" | sort -u | tr '\n' ' ') unknown types: $(grep -c 'unknown type name' "$RESULT/logs/$n.log"); $(grep -m1 -E '^ *> ?assert|^ *assert' "$RESULT/logs/$n.log" | cut -c1-160)"
  head -c 200000 "$RESULT/logs/$n.log" > "$RESULT/logs/$n.cut"; mv "$RESULT/logs/$n.cut" "$RESULT/logs/$n.log" ) | tee -a "$RESULT/summary-mr-review.txt"; }
export -f t1
{ for d in src fix; do echo "$d vlib/v/tests/module_cache_new_module_test.v"; done
  for f in vlib/compress/brotli/brotli_test.v vlib/v/compiler_tests/module_cache_inputs_test.v vlib/v/compiler_tests/native_and_builtin_module_cache_reuse_test.v; do for d in pre fix; do echo "$d $f"; done; done
  for f in vlib/v/tests/generics/unused_generic_multi_return_test.v vlib/v/compiler_tests/module_cache_incremental_test.v vlib/v/tests/module_cache_reuse_test.v; do echo "fix $f"; done; } | xargs -P 3 -n 2 bash -c 't1 "$0" "$1"'

# Without cached modules the C must be the same with and without the fix. Times of whole builds, the best of 5.
mkdir same && cp -r "$P/19_modules_of_vlib/1/." same/ && cp -r "$P/19_modules_of_vlib/2/." same/
mkdir unused && cp -r "$P/21_unused_in_main/2/." unused/
best() { b=; for i in 1 2 3 4 5; do s=$(date +%s%N); "$@" > /dev/null 2>&1; e=$(( ($(date +%s%N)-s)/1000000 )); [ -z "$b" ] || [ $e -lt "$b" ] && b=$e; done; echo "$b"; }
for q in same unused; do
  for d in src fix; do VTMP=$root/tmp-c-$d; mkdir -p "$VTMP"; VTMP=$VTMP "$root/$d/v" -nocache -o "$root/$q-$d.c" "$q" > /dev/null 2>&1; sed -i "s#$root/$d#ROOT#g" "$q-$d.c"; done
  if [ -s "$q-src.c" ] && cmp -s "$q-src.c" "$q-fix.c"; then echo "NOCACHE C of $q: the same ($(wc -c < "$q-src.c") bytes)"
  else echo "NOCACHE C of $q: DIFFERENT, $(diff "$q-src.c" "$q-fix.c" | grep -c '^[<>]') lines: $(diff "$q-src.c" "$q-fix.c" | grep '^[<>]' | head -3 | cut -c1-160 | tr '\n' ' ')"; fi | tee -a "$o"
done
for d in src fix; do echo "TIME $d -nocache to C: $(export VTMP=$root/tmp-c-$d; best "$root/$d/v" -nocache -o "$root/x-$d.c" same) ms" | tee -a "$o"; done
exit 0
#PATCHES
ZGlmZiAtLWdpdCBhL3ZsaWIvdi9nZW4vYy90eXBlcy52IGIvdmxpYi92L2dlbi9jL3R5cGVzLnYK
aW5kZXggNmU1OTlkYTA5MmFmNTFjYjQ0N2M5YzdkYjJmMzk0ZDVkNTIxZDM4Ny4uZTkxMThjNWFm
NDUxZTNlMGU0ZTcyNDkwYzM4ODdkNWI2ODkwMDNjMyAxMDA2NDQKLS0tIGEvdmxpYi92L2dlbi9j
L3R5cGVzLnYKKysrIGIvdmxpYi92L2dlbi9jL3R5cGVzLnYKQEAgLTE0OTEsOSArMTQ5MSwxMiBA
QCBmbiAobXV0IGcgRmxhdEdlbikgY29sbGVjdF9jaGVja2VyX2RlY2xhcmF0aW9uX3NpZ25hdHVy
ZV90eXBlcygpIHsKIAkJfQogCQkvLyBTZWxlY3RlZCBkZWNsYXJhdGlvbnMgYWxyZWFkeSBzdXBw
bGllZCB0aGVpciBjb25jcmV0ZSBzaWduYXR1cmVzLiBBCiAJCS8vIHBydW5lZCBmdW5jdGlvbidz
IHR1cGxlIGNhbiBuYW1lIGdlbmVyaWMgc3RydWN0cyB0aGF0IHdlcmUgbmV2ZXIgZW1pdHRlZC4K
KwkJLy8gVGhlIGZ1bmN0aW9ucyBvZiBhIGNhY2hlZCBtb2R1bGUgYXJlIG5vdCBwcnVuZWQ6IGNh
Y2hlZF9oZWFkZXJfZm9yd2FyZF9kZWNscworCQkvLyBhbHNvIGRlY2xhcmVzIHRob3NlIHRoYXQg
dGhlIHByb2dyYW0gZG9lcyBub3QgdXNlLgogCQlpZiAocmV0IGlzIHR5cGVzLk11bHRpUmV0dXJu
IHx8IChyZXQgaXMgdHlwZXMuUmVzdWx0VHlwZSAmJiByZXQuYmFzZV90eXBlIGlzIHR5cGVzLk11
bHRpUmV0dXJuKQogCQkJfHwgKHJldCBpcyB0eXBlcy5PcHRpb25UeXBlICYmIHJldC5iYXNlX3R5
cGUgaXMgdHlwZXMuTXVsdGlSZXR1cm4pKQotCQkJJiYgZy5oYXNfdXNlZF9mbl9maWx0ZXIoKSAm
JiAhZy51c2VkX2ZuX2NvbnRhaW5zKG5hbWUpIHsKKwkJCSYmIGcuaGFzX3VzZWRfZm5fZmlsdGVy
KCkgJiYgIWcudXNlZF9mbl9jb250YWlucyhuYW1lKQorCQkJJiYgIShnLnRjLmZuX3R5cGVfZmls
ZXNbbmFtZV0gb3IgeyAnJyB9KS5lbmRzX3dpdGgoJy52aCcpIHsKIAkJCWNvbnRpbnVlCiAJCX0K
IAkJaWYgIXNlZW4uaW5zZXJ0KHJldCkgewo=
