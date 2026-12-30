#!/usr/bin/env bash
# Master and master with the fix: programs and tests that reuse cached modules.
set -uo pipefail
root=$PWD; mkdir -p "$RESULT"
getv() { # <dir> <commit> : a checkout of vlang/v with a compiler of its own
  mkdir "$1" && ( cd "$1" && git init -q && git fetch -q --depth 1 https://github.com/vlang/v "$2" && git checkout -q FETCH_HEAD && tar -xf "$root/dl/base.tar" && ./v -o vn cmd/v && mv -f vn v && ./v version ); }
sub() { cp -r --reflink=auto "$1" "$2" && ( cd "$2" && git apply --whitespace=nowarn "$3" && ./v -o vn cmd/v > build.log 2>&1 && mv -f vn v || { echo "$2: BUILD FAILED"; tail -20 build.log; } ); }
clean() { env -u GITHUB_JOB -u CI -u GITHUB_ACTIONS VTMP="$root/tmp-$1" V3CACHE="$root/tmp-$1/cache" "${@:2}"; }
M=898767ef6cec15617d3c4e71162db14519fbe43c
sed '1,/^#PATCHES$/d' "$0" | base64 -d > mr.patch
getv src "$M" && sub src fix "$root/mr.patch" || exit 1
( cd src && git apply --whitespace=nowarn --include='*_test.v' "$root/mr.patch" ) # the new test, on master too
mkdir -p proj/answers; echo "module answers
pub fn answer() int { return 42 }" > proj/answers/answers.v
for d in src fix; do for cc in default gcc clang tcc; do f=; [ $cc = default ] || f="-cc $cc"
  t=$root/tmp-$d-$cc; mkdir -p "$t"; run() { env -u GITHUB_JOB -u CI -u GITHUB_ACTIONS VTMP="$t" "$root/$d/v" $f "$@"; }
  echo "fn main() { println('first') }" > proj/main.v; a=$(run run proj/main.v 2>&1 | tail -1)
  printf 'import answers\nfn main() { println(answers.answer()) }\n' > proj/main.v; run run proj/main.v > o 2>&1; rc=$?
  echo "PROJECT $d [$cc] first: $a; with a module: rc=$rc, $(grep -c 'unknown type name' o) unknown types; $(grep -vE '^ |\^' o | head -2 | cut -c1-220 | tr '\n' ' ')" | tee -a "$RESULT/summary-mr.txt"; cp o "$RESULT/project-$d-$cc.log"
  mkdir -p newp-$d-$cc; ( cd newp-$d-$cc && run init > /dev/null 2>&1; run test . > ../o2 2>&1; echo "V-INIT-TEST $d [$cc] rc=$?" ) | tee -a "$RESULT/summary-mr.txt"
done; done
tests='vlib/v/tests/module_cache_reuse_test.v cmd/tools/vcreate/vcreate_noninteractive_test.v vlib/compress/brotli/brotli_test.v vlib/v/compiler_tests/module_cache_declarations_test.v vlib/v/compiler_tests/module_cache_inputs_test.v vlib/v/compiler_tests/module_cache_test.v vlib/v/compiler_tests/module_cache_units_test.v vlib/v/compiler_tests/native_and_builtin_module_cache_reuse_test.v vlib/v/compiler_tests/tmpl_cache_inputs_test.v vlib/v/gen/c/cached_interface_dispatch_test.v vlib/v/gen/c/cache_program_module_test.v vlib/v/gen/c/translated_libc_names_test.v vlib/v/slow_tests/inout/compiler_test.v vlib/v/tests/program_executable_cache_test.v vlib/v/tests/generics/generic_foreign_argument_identity_test.v vlib/v/tests/generics/unused_generic_multi_return_test.v vlib/v/tests/skip_unused/generic_fn_instantiation_pruning_test.v'
t1() { d=$1; f=$2; n=$(echo "$d-$f" | tr '/' '_'); mkdir -p "$root/tmp-t-$n"; ( cd "$d" && clean "t-$n" timeout 900 ./v test "$f" > "$RESULT/$n.log" 2>&1; echo "TEST $d rc=$? $f: $(grep -oE '^[^ ]*_test\.v:[0-9]+: fn test_[a-z0-9_]*' "$RESULT/$n.log" | sed 's/.*fn //' | sort -u | tr '\n' ' ') unknown types: $(grep -c 'unknown type name' "$RESULT/$n.log")" ) | tee -a "$RESULT/summary-mr.txt"; tail -c 60000 "$RESULT/$n.log" > o-$n && mv o-$n "$RESULT/$n.log"; rm -rf "$root/tmp-t-$n"; }
export -f t1 clean; export root RESULT
for f in $tests; do for d in src fix; do echo "$d $f"; done; done | xargs -P 4 -n 2 bash -c 't1 "$0" "$1"'
( cd fix && ./v fmt -verify vlib/v/gen/c/types.v vlib/v/tests/module_cache_reuse_test.v; echo "FMT fix rc=$?" ) | tee -a "$RESULT/summary-mr.txt"
exit 0
#PATCHES
ZGlmZiAtLWdpdCBhL3ZsaWIvdi9nZW4vYy90eXBlcy52IGIvdmxpYi92L2dlbi9jL3R5cGVzLnYKaW5kZXggNmU1OTlkYTA5MmFmNTFjYjQ0N2M5YzdkYjJmMzk0ZDVkNTIxZDM4Ny4uZTkxMThjNWFmNDUxZTNl
MGU0ZTcyNDkwYzM4ODdkNWI2ODkwMDNjMyAxMDA2NDQKLS0tIGEvdmxpYi92L2dlbi9jL3R5cGVzLnYKKysrIGIvdmxpYi92L2dlbi9jL3R5cGVzLnYKQEAgLTE0OTEsOSArMTQ5MSwxMiBAQCBmbiAobXV0IGcg
RmxhdEdlbikgY29sbGVjdF9jaGVja2VyX2RlY2xhcmF0aW9uX3NpZ25hdHVyZV90eXBlcygpIHsKIAkJfQogCQkvLyBTZWxlY3RlZCBkZWNsYXJhdGlvbnMgYWxyZWFkeSBzdXBwbGllZCB0aGVpciBjb25jcmV0
ZSBzaWduYXR1cmVzLiBBCiAJCS8vIHBydW5lZCBmdW5jdGlvbidzIHR1cGxlIGNhbiBuYW1lIGdlbmVyaWMgc3RydWN0cyB0aGF0IHdlcmUgbmV2ZXIgZW1pdHRlZC4KKwkJLy8gVGhlIGZ1bmN0aW9ucyBvZiBh
IGNhY2hlZCBtb2R1bGUgYXJlIG5vdCBwcnVuZWQ6IGNhY2hlZF9oZWFkZXJfZm9yd2FyZF9kZWNscworCQkvLyBhbHNvIGRlY2xhcmVzIHRob3NlIHRoYXQgdGhlIHByb2dyYW0gZG9lcyBub3QgdXNlLgogCQlp
ZiAocmV0IGlzIHR5cGVzLk11bHRpUmV0dXJuIHx8IChyZXQgaXMgdHlwZXMuUmVzdWx0VHlwZSAmJiByZXQuYmFzZV90eXBlIGlzIHR5cGVzLk11bHRpUmV0dXJuKQogCQkJfHwgKHJldCBpcyB0eXBlcy5PcHRp
b25UeXBlICYmIHJldC5iYXNlX3R5cGUgaXMgdHlwZXMuTXVsdGlSZXR1cm4pKQotCQkJJiYgZy5oYXNfdXNlZF9mbl9maWx0ZXIoKSAmJiAhZy51c2VkX2ZuX2NvbnRhaW5zKG5hbWUpIHsKKwkJCSYmIGcuaGFz
X3VzZWRfZm5fZmlsdGVyKCkgJiYgIWcudXNlZF9mbl9jb250YWlucyhuYW1lKQorCQkJJiYgIShnLnRjLmZuX3R5cGVfZmlsZXNbbmFtZV0gb3IgeyAnJyB9KS5lbmRzX3dpdGgoJy52aCcpIHsKIAkJCWNvbnRp
bnVlCiAJCX0KIAkJaWYgIXNlZW4uaW5zZXJ0KHJldCkgewpkaWZmIC0tZ2l0IGEvdmxpYi92L3Rlc3RzL21vZHVsZV9jYWNoZV9yZXVzZV90ZXN0LnYgYi92bGliL3YvdGVzdHMvbW9kdWxlX2NhY2hlX3JldXNl
X3Rlc3QudgppbmRleCBkODk0OWFlMTlkYTVhNjEzYzYzZDU2Y2M0NTg5YjkwYzRlZDRiZTRlLi5jNDQ1MGRlZWFlNzM5MjQ4NDZmYzViZDI2N2ZkNmNlZDNiZTEzNDc3IDEwMDY0NAotLS0gYS92bGliL3YvdGVz
dHMvbW9kdWxlX2NhY2hlX3JldXNlX3Rlc3QudgorKysgYi92bGliL3YvdGVzdHMvbW9kdWxlX2NhY2hlX3JldXNlX3Rlc3QudgpAQCAtMTc2LDYgKzE3NiwzNyBAQCBmbiB0ZXN0X2RlZmF1bHRfY2FjaGVfcmV1
c2VzX21vZHVsZXNfYW5kX2hvbm9yc19vcHRfb3V0cygpIHsKIAl9CiB9CiAKKy8vIFRoZSBvYmplY3Qgb2YgYSBuZXcgbW9kdWxlIGFsc28gZGVjbGFyZXMgdGhlIGZ1bmN0aW9ucyBvZiBjYWNoZWQgbW9kdWxl
cyB0aGF0IHRoZSBwcm9ncmFtCisvLyBkb2VzIG5vdCB1c2UsIHNvIGl0IG5lZWRzIHRoZSBDIHR5cGVzIG9mIHRoZWlyIG11bHRpcGxlIHJldHVybiB2YWx1ZXMuCitmbiB0ZXN0X25ld19tb2R1bGVfY29tcGls
ZXNfYmVzaWRlX2NhY2hlZF9tb2R1bGVzKCkgeworCSRpZiAhbGludXggJiYgIW1hY29zIHsKKwkJcmV0dXJuCisJfQorCWZvciBjb21waWxlciBpbiBbJ2NjJywgJ3RjYyddIHsKKwkJcm9vdCA6PSBuZXdfcHJv
amVjdCgnbW9kdWxlX2NhY2hlX25ld19tb2R1bGVfJHtjb21waWxlcn0nKQorCQlzYXZlZCA6PSBwaW5fbW9kdWxlX2NhY2hlKG9zLmpvaW5fcGF0aChyb290LCAnY2FjaGUnKSkKKwkJZGVmZXIgeworCQkJZm9y
IGVudiBpbiBzYXZlZCB7IGVudi5yZXN0b3JlKCkgfQorCQkJb3Mucm1kaXJfYWxsKHJvb3QpIG9yIHt9CisJCX0KKwkJbWFpbl9maWxlIDo9IG9zLmpvaW5fcGF0aChyb290LCAnbWFpbi52JykKKwkJZmxhZ3Mg
Oj0gWyctY2MnLCBjb21waWxlciwgLi4ubW9kdWxlX2NhY2hlX25vX2djX2ZsYWdzKCksICctbm8tcmV0cnktY29tcGlsYXRpb24nXQorCQlvcy53cml0ZV9maWxlKG1haW5fZmlsZSwgImZuIG1haW4oKSB7IHBy
aW50bG4oJ2ZpcnN0JykgfVxuIikhCisJCWJ1aWxkKHJvb3QsIGZsYWdzLCBtYWluX2ZpbGUsICdmaXJzdCcpCisJCWFzc2VydCBtb2R1bGVfb2JqZWN0cyhyb290KS5hbnkob3MuZmlsZV9uYW1lKGl0KS5zdGFy
dHNfd2l0aCgnYnVpbHRpbl8nKSkKKwkJb3MubWtkaXJfYWxsKG9zLmpvaW5fcGF0aChyb290LCAnYW5zd2VycycpKSEKKwkJb3Mud3JpdGVfZmlsZShvcy5qb2luX3BhdGgocm9vdCwgJ2Fuc3dlcnMnLCAnYW5z
d2Vycy52JyksICdtb2R1bGUgYW5zd2VycworcHViIGZuIGFuc3dlcigpIGludCB7IHJldHVybiA0MiB9CisnKSEKKwkJb3Mud3JpdGVfZmlsZShtYWluX2ZpbGUsICdpbXBvcnQgYW5zd2VycworZm4gbWFpbigp
IHsgcHJpbnRsbihhbnN3ZXJzLmFuc3dlcigpKSB9CisnKSEKKwkJYnVpbGQocm9vdCwgZmxhZ3MsIG1haW5fZmlsZSwgJ3NlY29uZCcpCisJCWFzc2VydCBtb2R1bGVfb2JqZWN0cyhyb290KS5hbnkob3MuZmls
ZV9uYW1lKGl0KS5zdGFydHNfd2l0aCgnYW5zd2Vyc18nKSkKKwkJYXNzZXJ0IHJ1bl9idWlsdChyb290LCAnc2Vjb25kJykgPT0gJzQyJworCX0KK30KKwogZm4gYXNzZXJ0X2NsaV9jYWNoZV9vcHRfb3V0KHJv
b3Qgc3RyaW5nLCBmbGFncyBbXXN0cmluZywgbWFpbl9maWxlIHN0cmluZywgb3B0aW9uIHN0cmluZykgewogCWRpc2FibGVkIDo9IGJ1aWxkKHJvb3QsIFsuLi5mbGFncywgb3B0aW9uXSwgbWFpbl9maWxlLCAn
ZGlzYWJsZWQnKQogCWFzc2VydCBwYXJzZWRfc291cmNlX2ZpbGVzKGRpc2FibGVkKSA+IDEsIGRpc2FibGVkCg==
