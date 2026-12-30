#!/usr/bin/env bash
# The newest master, with and without the fix of the multiple return types of cached modules.
set -uo pipefail
root=$PWD; mkdir -p "$RESULT"
getv() { # <dir> <commit> : a checkout of vlang/v with a compiler of its own
  mkdir "$1" && ( cd "$1" && git init -q && git fetch -q --depth 1 https://github.com/vlang/v "$2" && git checkout -q FETCH_HEAD && tar -xf "$root/dl/base.tar" && ./v -o vn cmd/v && mv -f vn v && ./v version ); }
sub() { cp -r --reflink=auto "$1" "$2" && ( cd "$2" && git apply --whitespace=nowarn "$3" && ./v -o vn cmd/v > build.log 2>&1 && mv -f vn v || { echo "$2: BUILD FAILED"; tail -20 build.log; } ); }
clean() { env -u GITHUB_JOB -u CI -u GITHUB_ACTIONS VTMP="$root/tmp-$1" V3CACHE="$root/tmp-$1/cache" "${@:2}"; }
M=f1fce301ec8c198f7ba461e854c2ce459ca15026
sed '1,/^#PATCHES$/d' "$0" | base64 -d > mr.patch
getv src "$M" && sub src fix "$root/mr.patch" || exit 1
( cd src && git apply --whitespace=nowarn --include='*_test.v' "$root/mr.patch" ) # the new test, on master too
o=$RESULT/summary-mr2.txt
# The steps of the issue, with a new cache each time.
for d in src fix; do for opt in '-cc gcc' '-cc clang' '' '-cc gcc -prod'; do n=$d$(echo "$opt" | tr -d ' '); t=$root/tmp-$n; rm -rf "$t" "hello-$n"; mkdir -p "$t" "hello-$n/answers"; (
  cd "hello-$n"; run() { env -u GITHUB_JOB -u CI -u GITHUB_ACTIONS VTMP="$t" V3CACHE="$t/cache" "$root/$d/v" $opt "$@"; }
  echo "fn main() { println('first') }" > main.v; a=$(run -no-retry-compilation run . 2>&1 | tail -1)
  printf 'module answers\n\npub fn answer() int {\n\treturn 42\n}\n' > answers/answers.v
  printf 'import answers\n\nfn main() {\n\tprintln(answers.answer())\n}\n' > main.v
  run -no-retry-compilation run . > "$RESULT/steps-$n.log" 2>&1; r=$?
  s=$(date +%s%N); printf '\nfn other() {}\n' >> main.v; run run . > "$RESULT/plain-$n.log" 2>&1; r2=$?; e=$(( ($(date +%s%N)-s)/1000000 ))
  echo "STEPS $d [$opt] first: $a; second: rc=$r, $(grep -c 'unknown type name' "$RESULT/steps-$n.log") unknown types; plain: rc=$r2, $e ms, $(tail -1 "$RESULT/plain-$n.log" | cut -c1-80)" ) | tee -a "$o"
done; done
t1() { d=$1; f=$2; n=$(echo "$d-$f" | tr '/' '_'); mkdir -p "$root/tmp-t-$n"; ( cd "$d" && clean "t-$n" timeout 900 ./v test "$f" > "$RESULT/$n.log" 2>&1; echo "TEST $d rc=$? $f: $(grep -oE '^[^ ]*_test\.v:[0-9]+: fn test_[a-z_0-9]*' "$RESULT/$n.log" | sed 's/.*fn //' | sort -u | tr '\n' ' ') unknown types: $(grep -c 'unknown type name' "$RESULT/$n.log")" ) | tee -a "$RESULT/summary-mr2.txt"; }
export -f t1 clean; export root RESULT
for f in vlib/v/tests/module_cache_reuse_test.v vlib/v/gen/c/multi_return_test.v; do [ -f "fix/$f" ] && for d in src fix; do echo "$d $f"; done; done | xargs -P 4 -n 2 bash -c 't1 "$0" "$1"'
( cd fix && ./v fmt -verify vlib/v/gen/c/types.v vlib/v/tests/module_cache_reuse_test.v; echo "FMT fix rc=$?" ) | tee -a "$o"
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
X3Rlc3QudgppbmRleCBkODk0OWFlMTlkYTVhNjEzYzYzZDU2Y2M0NTg5YjkwYzRlZDRiZTRlLi5iM2UxYTE3ODIwMmNlMjkwZTdlMWQ1NzY4MTNmOWZkZGUyMmRhY2ZhIDEwMDY0NAotLS0gYS92bGliL3YvdGVz
dHMvbW9kdWxlX2NhY2hlX3JldXNlX3Rlc3QudgorKysgYi92bGliL3YvdGVzdHMvbW9kdWxlX2NhY2hlX3JldXNlX3Rlc3QudgpAQCAtMTc2LDYgKzE3NiwzNSBAQCBmbiB0ZXN0X2RlZmF1bHRfY2FjaGVfcmV1
c2VzX21vZHVsZXNfYW5kX2hvbm9yc19vcHRfb3V0cygpIHsKIAl9CiB9CiAKKy8vIFRoZSBvYmplY3Qgb2YgYSBuZXcgbW9kdWxlIGFsc28gZGVjbGFyZXMgdGhlIGZ1bmN0aW9ucyBvZiBjYWNoZWQgbW9kdWxl
cyB0aGF0IHRoZSBwcm9ncmFtCisvLyBkb2VzIG5vdCB1c2UsIHNvIGl0IG5lZWRzIHRoZSBDIHR5cGVzIG9mIHRoZWlyIG11bHRpcGxlIHJldHVybiB2YWx1ZXMuCitmbiB0ZXN0X25ld19tb2R1bGVfY29tcGls
ZXNfYmVzaWRlX2NhY2hlZF9tb2R1bGVzKCkgeworCSRpZiAhbGludXggJiYgIW1hY29zIHsKKwkJcmV0dXJuCisJfQorCXJvb3QgOj0gbmV3X3Byb2plY3QoJ21vZHVsZV9jYWNoZV9uZXdfbW9kdWxlJykKKwlz
YXZlZCA6PSBwaW5fbW9kdWxlX2NhY2hlKG9zLmpvaW5fcGF0aChyb290LCAnY2FjaGUnKSkKKwlkZWZlciB7CisJCWZvciBlbnYgaW4gc2F2ZWQgeyBlbnYucmVzdG9yZSgpIH0KKwkJb3Mucm1kaXJfYWxsKHJv
b3QpIG9yIHt9CisJfQorCW1haW5fZmlsZSA6PSBvcy5qb2luX3BhdGgocm9vdCwgJ21haW4udicpCisJZmxhZ3MgOj0gWyctY2MnLCAnY2MnLCAuLi5tb2R1bGVfY2FjaGVfbm9fZ2NfZmxhZ3MoKSwgJy1uby1y
ZXRyeS1jb21waWxhdGlvbiddCisJb3Mud3JpdGVfZmlsZShtYWluX2ZpbGUsICJmbiBtYWluKCkgeyBwcmludGxuKCdmaXJzdCcpIH1cbiIpIQorCWJ1aWxkKHJvb3QsIGZsYWdzLCBtYWluX2ZpbGUsICdmaXJz
dCcpCisJYXNzZXJ0IG1vZHVsZV9vYmplY3RzKHJvb3QpLmFueShvcy5maWxlX25hbWUoaXQpLnN0YXJ0c193aXRoKCdidWlsdGluXycpKQorCW9zLm1rZGlyX2FsbChvcy5qb2luX3BhdGgocm9vdCwgJ2Fuc3dl
cnMnKSkhCisJb3Mud3JpdGVfZmlsZShvcy5qb2luX3BhdGgocm9vdCwgJ2Fuc3dlcnMnLCAnYW5zd2Vycy52JyksICdtb2R1bGUgYW5zd2VycworcHViIGZuIGFuc3dlcigpIGludCB7IHJldHVybiA0MiB9Cisn
KSEKKwlvcy53cml0ZV9maWxlKG1haW5fZmlsZSwgJ2ltcG9ydCBhbnN3ZXJzCitmbiBtYWluKCkgeyBwcmludGxuKGFuc3dlcnMuYW5zd2VyKCkpIH0KKycpIQorCWJ1aWxkKHJvb3QsIGZsYWdzLCBtYWluX2Zp
bGUsICdzZWNvbmQnKQorCWFzc2VydCBtb2R1bGVfb2JqZWN0cyhyb290KS5hbnkob3MuZmlsZV9uYW1lKGl0KS5zdGFydHNfd2l0aCgnYW5zd2Vyc18nKSkKKwlhc3NlcnQgcnVuX2J1aWx0KHJvb3QsICdzZWNv
bmQnKSA9PSAnNDInCit9CisKIGZuIGFzc2VydF9jbGlfY2FjaGVfb3B0X291dChyb290IHN0cmluZywgZmxhZ3MgW11zdHJpbmcsIG1haW5fZmlsZSBzdHJpbmcsIG9wdGlvbiBzdHJpbmcpIHsKIAlkaXNhYmxl
ZCA6PSBidWlsZChyb290LCBbLi4uZmxhZ3MsIG9wdGlvbl0sIG1haW5fZmlsZSwgJ2Rpc2FibGVkJykKIAlhc3NlcnQgcGFyc2VkX3NvdXJjZV9maWxlcyhkaXNhYmxlZCkgPiAxLCBkaXNhYmxlZAo=
