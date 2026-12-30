#!/usr/bin/env bash
# Second part of the review of #39090: modules that V really reads from the cache. A module of the project itself is always read
# from its source, so the module `lib` is installed in $VMODULES here. pre = the commit before b71afac25e, src = master, fix = src + patch.
set -uo pipefail
root=$PWD; mkdir -p "$RESULT/logs" w; o=$RESULT/summary-mr-installed.txt
getv() { mkdir "$1" && ( cd "$1" && git init -q && git fetch -q --depth 1 https://github.com/vlang/v "$2" && git checkout -q FETCH_HEAD && tar -xf "$root/dl/base.tar" && ./v -o vn cmd/v && mv -f vn v && ./v version ); }
sed '1,/^#PATCHES$/d' "$0" | base64 -d > mr.patch
getv pre b27fa4f858bb36ecc48e1b84e522c33e62c11e39 & getv src f1fce301ec8c198f7ba461e854c2ce459ca15026 || exit 1
wait; [ -x pre/v ] || { echo "pre: BUILD FAILED"; exit 1; }
cp -r --reflink=auto src fix && ( cd fix && git apply --whitespace=nowarn "$root/mr.patch" && ./v -o vn cmd/v > build.log 2>&1 && mv -f vn v ) || { echo "fix: BUILD FAILED"; exit 1; }
#PROGRAMS
box='pub struct Box[T] {
pub:
	value T
}
'
# <program> <compiler>: build 1 = a program with lib, build 2 = a new module beside it, build 3 = the program calls the function.
one() {
  p=$1; d=$2; t=$root/w/$p-$d; mkdir -p "$t/src" "$t/vm/lib" "$t/tmp"; ret=; body=; extra=$box
  case $p in
  a_plain) extra=; ret='(u16, i8)'; body='1, 2'; bind='a, b := lib.unused()'; call='int(a) + int(b)';;
  b_box) ret='(Box[int], int)'; body='Box[int]{1}, 2'; bind='a, b := lib.unused()'; call='a.value + b';;
  c_box_result) ret='!(Box[int], int)'; body='Box[int]{1}, 2'; bind='a, b := lib.unused()!'; call='a.value + b';;
  d_box_option) ret='?(Box[int], int)'; body='Box[int]{1}, 2'; bind='a, b := lib.unused()?'; call='a.value + b';;
  e_box_alone) ret='Box[int]'; body='Box[int]{3}'; bind='a := lib.unused()'; call='a.value';;
  f_box_param) par='b Box[int]'; ret='(Box[int], int)'; body='b, 2'; bind='a, b := lib.unused(lib.Box[int]{1})'; call='a.value + b';;
  g_box_method) extra=$box$'\npub struct S {}\n'; recv='(s S) '; ret='(int, Box[int])'; body='2, Box[int]{1}'; bind='a, b := lib.S{}.unused()'; call='a + b.value';;
  h_private) extra=$'struct Hidden {\n\tvalue int\n}\n\nfn hidden() (Hidden, int) {\n\treturn Hidden{3}, 2\n}\n'; ret='int'; body='hidden_value()'; bind='a := lib.unused()'; call='a'
    extra+=$'\nfn hidden_value() int {\n\th, _ := hidden()\n\treturn h.value\n}\n';;
  i_spec_comment) extra=$'// three returns the number of the spec\nfn three() int {\n\treturn 3\n}\n'; ret='int'; body='three()'; bind='a := lib.unused()'; call='a';;
  esac
  printf 'module lib\n\n%s\npub fn used() int {\n\treturn 1\n}\n\npub fn %sunused(%s) %s {\n\treturn %s\n}\n' "$extra" "${recv:-}" "${par:-}" "$ret" "$body" > "$t/vm/lib/lib.v"
  printf "Module {\n\tname: 'app'\n}\n" > "$t/src/v.mod"
  printf 'module answers\n\npub fn answer() int {\n\treturn 42\n}\n' > "$t/answers.v"
  printf 'import lib\n\nfn main() {\n\tprintln(lib.used())\n}\n' > "$t/m1"
  printf 'import answers\nimport lib\n\nfn main() {\n\tprintln(lib.used() + answers.answer())\n}\n' > "$t/m2"
  printf 'import answers\nimport lib\n\nfn main() {\n\t%s\n\tprintln(%s + lib.used() + answers.answer())\n}\n' "$bind" "$call" > "$t/m3"
  line="R $p $d:"; cd "$t/src"
  for s in 1 2 3; do
    cp "$t/m$s" main.v; [ $s = 2 ] && { mkdir answers; cp "$t/answers.v" answers/; }
    env -u GITHUB_JOB -u CI -u GITHUB_ACTIONS VMODULES="$t/vm" VTMP="$t/tmp" V3CACHE="$t/tmp/cache" V3_CACHE_TRACE=1 timeout -k 5 120 "$root/$d/v" -cc gcc -no-retry-compilation -show-timings -o "$t/prog$s" . > "$t/log$s" 2>&1; rc=$?
    out=; [ $rc = 0 ] && out=$(timeout 20 "$t/prog$s" 2>&1 | head -c 80)
    from=source; grep -qE '\.vh files:.*/lib_[0-9a-f]+\.vh' "$t/log$s" && from=header
    line+=" build $s rc=$rc '$out' lib from $from, unknown types $(grep -c 'unknown type name' "$t/log$s") $(grep -oE 'unknown type name [^ ]*(Box|Hidden)[^ ]*' "$t/log$s" | sort -u | head -2 | cut -c19- | tr '\n' ' ')$(grep -oE 'cache miss: module=lib.*' "$t/log$s" | head -1 | sed 's/^/[/;s/$/]/');"
    [ $rc = 0 ] || head -c 5000 "$t/log$s" | sed "s#$root#ROOT#g" > "$RESULT/logs/$p-$d-$s.log"
  done
  [ "$d" = fix ] && find "$t/tmp" -name 'lib_*.vh' | head -1 | xargs -r cat > "$RESULT/logs/$p-header.txt"
  echo "$line" > "$root/w/$p-$d.txt"; cd "$root"
}
export -f one; export root RESULT box
for p in a_plain b_box c_box_result d_box_option e_box_alone f_box_param g_box_method h_private i_spec_comment; do for d in pre src fix; do echo "$p $d"; done; done | xargs -P 4 -n 2 bash -c 'one "$0" "$1"'
cat w/*.txt | LC_ALL=C sort | tee "$o"

# Modules of vlib that are never taken from the cache: every program twice, the second build should have no miss.
again() { m=$1; d=$2; t=$root/w/v-$m-$d; mkdir -p "$t/src" "$t/tmp"; cd "$t/src"
  for s in 1 2; do printf 'import %s as _\n\nfn main() {\n\tprintln(%s.str())\n}\n' "$m" $s > main.v; b=$(date +%s%N)
    env -u GITHUB_JOB -u CI -u GITHUB_ACTIONS VTMP="$t/tmp" V3CACHE="$t/tmp/cache" V3_CACHE_TRACE=1 timeout -k 5 170 "$root/$d/v" -cc gcc -no-retry-compilation -o "$t/prog" . > "$t/log$s" 2>&1; rc=$?; ms=$(( ($(date +%s%N)-b)/1000000 )); done
  echo "AGAIN $m $d: rc=$rc, second build $ms ms, misses: $(grep -oE 'cache miss: .*' "$t/log2" | sort -u | tr '\n' ';')"
  [ $rc = 0 ] || head -c 3000 "$t/log2" | sed "s#$root#ROOT#g" > "$RESULT/logs/again-$m-$d.log"; }
export -f again
for m in veb mcp net.grpc text.font; do for d in pre fix; do echo "$m $d"; done; done | xargs -P 4 -n 2 bash -c 'again "$0" "$1"' | tee -a "$o"
exit 0
#PATCHES
ZGlmZiAtLWdpdCBhL3ZsaWIvdi9nZW4vYy90eXBlcy52IGIvdmxpYi92L2dlbi9jL3R5cGVzLnYK
aW5kZXggNmU1OTlkYTA5MmFmNTFjYjQ0N2M5YzdkYjJmMzk0ZDVkNTIxZDM4Ny4uYzc4MjMyYTdi
YmFhZjczZTU0OTAzYzg0ZmFlYzUyNzRjYWNjZGNiZSAxMDA2NDQKLS0tIGEvdmxpYi92L2dlbi9j
L3R5cGVzLnYKKysrIGIvdmxpYi92L2dlbi9jL3R5cGVzLnYKQEAgLTE0OTEsOSArMTQ5MSwxMiBA
QCBmbiAobXV0IGcgRmxhdEdlbikgY29sbGVjdF9jaGVja2VyX2RlY2xhcmF0aW9uX3NpZ25hdHVy
ZV90eXBlcygpIHsKIAkJfQogCQkvLyBTZWxlY3RlZCBkZWNsYXJhdGlvbnMgYWxyZWFkeSBzdXBw
bGllZCB0aGVpciBjb25jcmV0ZSBzaWduYXR1cmVzLiBBCiAJCS8vIHBydW5lZCBmdW5jdGlvbidz
IHR1cGxlIGNhbiBuYW1lIGdlbmVyaWMgc3RydWN0cyB0aGF0IHdlcmUgbmV2ZXIgZW1pdHRlZC4K
KwkJLy8gY2FjaGVkX2hlYWRlcl9mb3J3YXJkX2RlY2xzIGRlY2xhcmVzIHRoZSBmdW5jdGlvbnMg
b2YgY2FjaGVkIG1vZHVsZXMgZXZlbgorCQkvLyBpZiB0aGUgcHJvZ3JhbSBkb2VzIG5vdCB1c2Ug
dGhlbSwgc28gdGhlaXIgdHVwbGVzIGFyZSBuZWVkZWQuCiAJCWlmIChyZXQgaXMgdHlwZXMuTXVs
dGlSZXR1cm4gfHwgKHJldCBpcyB0eXBlcy5SZXN1bHRUeXBlICYmIHJldC5iYXNlX3R5cGUgaXMg
dHlwZXMuTXVsdGlSZXR1cm4pCiAJCQl8fCAocmV0IGlzIHR5cGVzLk9wdGlvblR5cGUgJiYgcmV0
LmJhc2VfdHlwZSBpcyB0eXBlcy5NdWx0aVJldHVybikpCi0JCQkmJiBnLmhhc191c2VkX2ZuX2Zp
bHRlcigpICYmICFnLnVzZWRfZm5fY29udGFpbnMobmFtZSkgeworCQkJJiYgZy5oYXNfdXNlZF9m
bl9maWx0ZXIoKSAmJiAhZy51c2VkX2ZuX2NvbnRhaW5zKG5hbWUpCisJCQkmJiAhKGcudGMuZm5f
dHlwZV9maWxlc1tuYW1lXSBvciB7ICcnIH0pLmVuZHNfd2l0aCgnLnZoJykgewogCQkJY29udGlu
dWUKIAkJfQogCQlpZiAhc2Vlbi5pbnNlcnQocmV0KSB7Cg==
