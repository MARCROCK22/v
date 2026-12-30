#!/usr/bin/env bash
# E92 on a master where modules come from the cache. new = master + #39116 + the change, ctl = the same tree without the change (its tests
# stay). Both are built with -prod by gcc, each by the compiler in its own tree. 1. Real programs with mcp, net.grpc, text.font and v.gen.v, built three times; the second and third time
# main has one more function. 2. The tests of cmd/tools/vmcp. 3. The tests near the change.
root=$PWD; export root; clean="env -u GITHUB_JOB -u CI -u GITHUB_ACTIONS"
cp -r new ctl && sed '1,/^__PATCH__$/d' "$0" | base64 -d > change.patch && (cd ctl && git apply -R "$root/change.patch") || { echo "CTL TREE FAILED"; exit 1; }
for w in ctl new; do (cd $w && VTMP=$root/bt-$w $clean ./v -prod -cc gcc -o "$root/$w/vprod" cmd/v) > "$RESULT/build-$w.log" 2>&1 & done; wait
for w in ctl new; do [ -x $w/vprod ] || { echo "BUILD of $w FAILED"; tail -5 "$RESULT/build-$w.log"; exit 1; }; done; cp ctl/vprod ctl/v; echo "built after $SECONDS s: $(ctl/vprod version), $(new/vprod version)"
apps() { # <ctl|new> <cc>
  w=$1; cc=$2; t=$root/w/$w-$cc; mkdir -p "$t/tmp"; cd "$t/tree" || return
  for p in examples/mcp/server.v examples/mcp/conformance_server.v examples/grpc/client.v examples/grpc/server.v examples/veb/di/main.v cmd/tools/vmcp font.v; do
    f=$p; [ -d "$p" ] && f=$p/vmcp.v; line="APP $p [$cc] $w:"
    for s in 1 2 3; do [ $s = 1 ] || printf '\nfn added_%s() {}\n' $s >> "$f"; b=$(date +%s%N)
      env -u GITHUB_JOB -u CI -u GITHUB_ACTIONS VTMP="$t/tmp" V3CACHE="$t/tmp/v3" V3_CACHE_TRACE=1 timeout -k 5 300 "$root/$w/vprod" $([ "$cc" = default ] || echo "-cc $cc") -show-timings -o "$t/prog" "$p" > "$t/log" 2>&1; rc=$?
      line+=" build $s rc=$rc $(( ($(date +%s%N)-b)/1000000 )) ms;"
      [ $rc = 0 ] && ! grep -aq 'cache fallback' "$t/log" || { mkdir -p "$RESULT/logs"; grep -avE '^ +\.v files' "$t/log" | head -c 6000 > "$RESULT/logs/$(echo "$p" | tr / _)-$cc-$w-$s.log"; }; done
    echo "$line build 3: from headers: $(grep -aE '\.vh files:' "$t/log" | grep -oE '/(mcp|grpc|font|v|veb)_[0-9a-f]+\.vh' | sed -E 's#/(.*)_[0-9a-f]+\.vh#\1#' | sort -u | tr '\n' ' '); $(grep -aoE 'cache (miss: module|fallback): ?.*|cache miss: module=.*' "$t/log" | cut -c1-140 | sort -u | tr '\n' ';')"; done
}
export -f apps; mkdir w
for w in ctl new; do for cc in gcc default; do d=w/$w-$cc/tree; mkdir -p $d; cp -r $w/examples $w/cmd $w/v.mod $d/; printf 'import text.font as _\n\nfn main() {\n\tprintln(1)\n}\n' > $d/font.v; done; done
for cc in gcc default; do for w in ctl new; do echo "$w $cc"; done; done | xargs -P 2 -n 2 bash -c 'apps "$0" "$1"' | LC_ALL=C sort
rm -r w; echo "programs ready after $SECONDS s"
for w in ctl new; do (cd $w && $clean VJOBS=4 VTEST_HIDE_OK=1 VTEST_TIMEOUT=600 timeout 900 ./vprod -silent test cmd/tools/vmcp) > "$RESULT/vmcp.$w.log" 2>&1; echo "VMCP TESTS $w rc=$?: $(grep -a Summary "$RESULT/vmcp.$w.log" | tail -1) $(grep -aoE '_test\.v:[0-9]+: fn [a-z_0-9]+' "$RESULT/vmcp.$w.log" | sort -u | tr '\n' ' ')"; done
# The tests near the change (NEAR in the settings) with the patched compiler; each failure runs again alone with ctl, which has the same tests.
source new/.forkci/config; noci="env -u GITHUB_JOB -u CI -u GITHUB_ACTIONS"; export VJOBS=4 VTEST_HIDE_OK=1 VTEST_TIMEOUT=600
export VTEST_FAILED_LIST=$RESULT/near-failed.txt; : > "$VTEST_FAILED_LIST"
(cd new && $noci timeout 2400 "$NEWV" -silent test $NEAR > "$RESULT/near.log" 2>&1; echo "NEAR rc=$?: $NEAR"; grep -a Summary "$RESULT/near.log" | tail -1)
sort -u "$VTEST_FAILED_LIST" > near-list; unset VTEST_FAILED_LIST; bad=0
while read -r f; do [ -n "$f" ] || continue; f="vlib/${f#*vlib/}"
  (cd new && $noci timeout 600 "$NEWV" -silent test "$f") > "$RESULT/near.new.log" 2>&1; rn=$?; rb=absent
  [ ! -f "ctl/$f" ] || { (cd ctl && $noci timeout 600 "$root/ctl/vprod" -silent test "$f") > "$RESULT/near.ctl.log" 2>&1; rb=$?; }
  k=NEW; [ $rn = 0 ] && k=ONCE; [ $rn != 0 ] && [ "$rb" != 0 ] && [ "$rb" != absent ] && k=PREEXISTING; [ $k = NEW ] && bad=1
  echo "NEAR-FAIL-$k new=$rn ctl=$rb $f"; grep -aE 'assert|error:|panic' "$RESULT/near.new.log" | head -3 | cut -c1-220; [ $k = PREEXISTING ] && { echo "  without the change:"; grep -aE 'assert|error:|panic|timed out' "$RESULT/near.ctl.log" | head -3 | cut -c1-220; }; done < near-list
exit $bad
__PATCH__
ZGlmZiAtLWdpdCBhL3ZsaWIvdi9tb2R1bGVjYWNoZS9tb2R1bGVjYWNoZS52IGIvdmxpYi92L21vZHVsZWNhY2hlL21vZHVsZWNhY2hlLnYKaW5kZXggOTYy
ZDhlNThhY2VhNzM4OTM3ZDE1ZWEyMmNkMTkzMWZhZDc5NmY2Mi4uNGUxMjEwM2VkM2VhMzRlY2E4OTg5NmY1OTlkOThhNDkyY2EwMmQxYSAxMDA2NDQKLS0t
IGEvdmxpYi92L21vZHVsZWNhY2hlL21vZHVsZWNhY2hlLnYKKysrIGIvdmxpYi92L21vZHVsZWNhY2hlL21vZHVsZWNhY2hlLnYKQEAgLTc3MSw4ICs3NzEs
OCBAQCBmbiBzb3VyY2VfZmlsZV9mYWN0cyhwYXRoIHN0cmluZykgP1NvdXJjZUZpbGVGYWN0cyB7CiB9CiAKIC8vIHNvdXJjZV9maWxlX2ZhY3RzX2tpbmQg
bmFtZXMgdGhlIGZhY3RzIGluIHRoZSBtZW1vIG9mIGZpbGUgaGFzaGVzOyBpdCBjaGFuZ2VzCi0vLyB3aXRoIHRoZWlyIGVuY29kaW5nIChlbmNvZGVfc291
cmNlX2ZhY3RfbmFtZXMpLgotY29uc3Qgc291cmNlX2ZpbGVfZmFjdHNfa2luZCA9ICdmYWN0czQnCisvLyB3aXRoIHRoZWlyIGVuY29kaW5nIChlbmNvZGVf
c291cmNlX2ZhY3RfbmFtZXMpLCBhbmQgd2l0aCB0aGUgcnVsZXMgdGhhdCBmaW5kIHRoZW0uCitjb25zdCBzb3VyY2VfZmlsZV9mYWN0c19raW5kID0gJ2Zh
Y3RzNicKIAogZm4gc291cmNlX2ZpbGVfZmFjdHNfdW5jYWNoZWQocGF0aCBzdHJpbmcpIHN0cmluZyB7CiAJc291cmNlIDo9IG9zLnJlYWRfZmlsZShwYXRo
KSBvciB7IHJldHVybiAnJyB9CkBAIC05NTkxLDggKzk1OTEsOSBAQCBmbiBjX3N0cmluZ19leHByX3RleHQodmFsdWUgc3RyaW5nKSBzdHJpbmcgewogCXJl
dHVybiBvdXQuc3RyKCkKIH0KIAotLy8gQ29uc2VydmF0aXZlIGxleGljYWwgZGV0ZWN0aW9uOiBmYWxzZSBwb3NpdGl2ZXMgbWVyZWx5IGRpc2FibGUgY2Fj
aGluZy4KLS8vIERlY2xhcmF0aW9uLW9ubHkgY2FjaGUgaGVhZGVycyBjYW5ub3QgeWV0IGNhcnJ5IGluaGVyaXRlZCBjb250cmFjdCBtZXRhZGF0YS4KKy8v
IHNvdXJjZV9jb250YWluc19zcGVjX2NvbnRyYWN0cyByZXBvcnRzIHdoZXRoZXIgYHNvdXJjZWAgZGVjbGFyZXMgYSBgc3BlYyBmbmAgb3IgYQorLy8gYHNw
ZWMgaW50ZXJmYWNlYC4gU3VjaCBhIG1vZHVsZSBpcyBub3QgY2FjaGVkOiBkZWNsYXJhdGlvbi1vbmx5IGNhY2hlIGhlYWRlcnMgY2Fubm90CisvLyB5ZXQg
Y2FycnkgaW5oZXJpdGVkIGNvbnRyYWN0IG1ldGFkYXRhLgogZm4gc291cmNlX2NvbnRhaW5zX3NwZWNfY29udHJhY3RzKHNvdXJjZSBzdHJpbmcpIGJvb2wg
ewogCW11dCBvZmZzZXQgOj0gMAogCWZvciBvZmZzZXQgPCBzb3VyY2UubGVuIHsKQEAgLTk2MDcsOCArOTYwOCwzNCBAQCBmbiBzb3VyY2VfY29udGFpbnNf
c3BlY19jb250cmFjdHMoc291cmNlIHN0cmluZykgYm9vbCB7CiAJCW5leHQgOj0gc2tpcF9zaWduYXR1cmVfc3BhY2VfYW5kX2NvbW1lbnRzKHNvdXJjZSwg
b2Zmc2V0KQogCQlpZiBuZXh0IDwgc291cmNlLmxlbiAmJiAoc291cmNlW25leHQuLl0uc3RhcnRzX3dpdGgoJ2ZuJykKIAkJCXx8IHNvdXJjZVtuZXh0Li5d
LnN0YXJ0c193aXRoKCdpbnRlcmZhY2UnKSkgeworCQkJLy8gVGhlIHdvcmRzIGNhbiBhbHNvIGJlIGluIGEgY29tbWVudCAoYC8vIHNlZSB0aGUgc3BlY2Ag
YWJvdmUgYSBmdW5jdGlvbikgb3IKKwkJCS8vIGluIGEgc3RyaW5nLiBPbmx5IHRleHQgdGhhdCBoYXMgdGhlbSBpcyByZWFkIGFzIHRva2Vucy4KKwkJCXJl
dHVybiB0b2tlbnNfY29udGFpbl9zcGVjX2NvbnRyYWN0cyhzb3VyY2UpCisJCX0KKwl9CisJcmV0dXJuIGZhbHNlCit9CisKK2ZuIHRva2Vuc19jb250YWlu
X3NwZWNfY29udHJhY3RzKHNvdXJjZSBzdHJpbmcpIGJvb2wgeworCW11dCBzIDo9IHNjYW5uZXIubmV3X3NjYW5uZXIoJnByZWYuUHJlZmVyZW5jZXN7fSwg
Lm5vcm1hbCkKKwlzLmluaXQodW5zYWZlIHsgbmlsIH0sIHNvdXJjZSkKKwltdXQgdG9rIDo9IHMuc2NhbigpCisJZm9yIHRvayAhPSAuZW9mIHsKKwkJaXNf
c3BlYyA6PSB0b2sgPT0gLm5hbWUgJiYgcy5saXQgPT0gJ3NwZWMnCisJCXRvayA9IHMuc2NhbigpCisJCWlmICFpc19zcGVjIHsKKwkJCWNvbnRpbnVlCisJ
CX0KKwkJaWYgdG9rID09IC5rZXlfaW50ZXJmYWNlIHsKIAkJCXJldHVybiB0cnVlCiAJCX0KKwkJaWYgdG9rID09IC5rZXlfZm4geworCQkJLy8gQSBmdW5j
dGlvbiBoYXMgYSBuYW1lIGhlcmUuIGBzcGVjIGZuIChpbnQpIGludGAgaXMgYSBmaWVsZCBjYWxsZWQgYHNwZWNgLgorCQkJdG9rID0gcy5zY2FuKCkKKwkJ
CWlmIHRvayA9PSAubmFtZSB7CisJCQkJcmV0dXJuIHRydWUKKwkJCX0KKwkJfQogCX0KIAlyZXR1cm4gZmFsc2UKIH0K
