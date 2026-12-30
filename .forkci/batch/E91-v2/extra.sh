#!/usr/bin/env bash
# E91 v2. new = master + #39116 + the change, ctl = the same tree without the change (its tests stay). Both are built with -prod by gcc, each by the compiler in its own tree.
# 1. The new tests with ctl: they must fail there. 2. Times of builds that compile one module beside cached ones. 3. The tests near the change.
root=$PWD; export root; clean="env -u GITHUB_JOB -u CI -u GITHUB_ACTIONS"
cp -r new ctl && sed '1,/^__PATCH__$/d' "$0" | base64 -d > change.patch && (cd ctl && git apply -R "$root/change.patch") || { echo "CTL TREE FAILED"; exit 1; }
for w in ctl new; do (cd $w && VTMP=$root/bt-$w $clean ./v -prod -cc gcc -o "$root/$w/vprod" cmd/v) > "$RESULT/build-$w.log" 2>&1 & done; wait
for w in ctl new; do [ -x $w/vprod ] || { echo "BUILD of $w FAILED"; tail -5 "$RESULT/build-$w.log"; exit 1; }; done; cp ctl/vprod ctl/v; echo "built after $SECONDS s: $(ctl/vprod version), $(new/vprod version)"
for t in vlib/v/tests/module_cache_reuse_test.v vlib/v/transform/monomorphize_test.v; do for w in ctl new; do
  (cd $w && $clean timeout 900 ./vprod -silent test $t) > "$RESULT/$w-$(basename $t).log" 2>&1; rc=$?
  echo "TEST $w $(basename $t) rc=$rc $(grep -aoE '_test\.v:[0-9]+: fn [a-z_0-9]+' "$RESULT/$w-$(basename $t).log" | sort -u | tr '\n' ' ')"; done; done
cat > time.py <<'P'
import os, re, resource, statistics, subprocess, time
root = os.environ['root']; names = ('ctl', 'new')
BOX = 'module lib\n\npub struct Box[T] {\npub:\n\tvalue T\n}\n\npub fn first[T](b Box[T]) T { return b.value }\n\npub fn used() int { return 1 }\n\n'
SMALL = ['encoding.base64', 'strconv']; BIG = SMALL + ['net.http', 'crypto.sha256', 'log', 'flag', 'term', 'regex', 'time']
progs = {'plain': (SMALL, 'pub fn unused() int { return 3 }\n'), 'many_modules': (BIG, 'pub fn unused() int { return 3 }\n'),
         'generic': (SMALL, 'pub fn unused() Box[int] { return Box[int]{3} }\n'), 'nothing_compiled': (SMALL, 'pub fn unused() int { return 3 }\n')}
def write(path, text):
    os.makedirs(os.path.dirname(path), exist_ok=True); open(path, 'w').write(text)
def build(c, prog, i):
    d = f'{root}/t/{prog}-{c}'; imports, unused = progs[prog]; warm = prog == 'nothing_compiled'
    if i == 0: write(f'{d}/vm/lib/lib.v', BOX + unused)
    if i == 0 or not warm: write(f'{d}/vm/answers/answers.v', f'module answers\n\npub fn answer() int {{ return {i} }}\n')
    write(f'{d}/app/main.v', ''.join(f'import {m} as _\n' for m in imports) + f'import answers\nimport lib\n\nfn main() {{\n\tprintln(lib.used() + answers.answer() + {i})\n}}\n')
    env = {k: v for k, v in os.environ.items() if k not in ('CI', 'GITHUB_JOB', 'GITHUB_ACTIONS')}
    env.update(VMODULES=f'{d}/vm', VTMP=f'{d}/tmp', V3CACHE=f'{d}/tmp/v3', V3_CACHE_TRACE='1', V3_DISABLE_UNCHANGED_BUILD_CACHE='1')
    os.makedirs(env['VTMP'], exist_ok=True); a = resource.getrusage(resource.RUSAGE_CHILDREN); t = time.perf_counter()
    r = subprocess.run([f'{root}/{c}/vprod', '-cc', 'gcc', '-show-timings', '-o', f'{d}/prog', '.'], cwd=f'{d}/app', env=env, stdin=subprocess.DEVNULL, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, timeout=170)
    wall = (time.perf_counter() - t) * 1000; b = resource.getrusage(resource.RUSAGE_CHILDREN); out = r.stdout.decode(errors='replace')
    stage = lambda n: sum(float(x) for x in re.findall(r'^\s+' + n + r'(?: \([a-z ]+\))?\s+([0-9.]+) ms', out, re.M))
    return dict(wall=wall, cpu=(b.ru_utime + b.ru_stime - a.ru_utime - a.ru_stime) * 1000, markused=stage('markused'), mono=stage('monomorphize'), rc=r.returncode,
        compiled=out.count('Caching module '), again=re.findall(r'cache fallback: reason=(.{0,90})', out))
for prog in progs:
    res = {c: [] for c in names}
    for c in names: build(c, prog, 0)
    for i in range(1, 16):
        for c in (names if i % 2 else names[::-1]): res[c].append(build(c, prog, i))
    for c in names:
        r = res[c]; m = lambda k: statistics.median(x[k] for x in r)
        print(f"TIME {prog} {c}: wall {m('wall'):.0f}, cpu {m('cpu'):.0f}, markused {m('markused'):.1f}, monomorphize {m('mono'):.1f} ms; {len(r)} builds, {sum(x['rc'] != 0 for x in r)} failed, "
            f"{m('compiled'):.0f} module compiled, {sum(bool(x['again']) for x in r)} built again {sorted({y for x in r for y in x['again']})[:2]}", flush=True)
P
timeout 900 python3 -I time.py 2>&1 | tee "$RESULT/time.txt"; echo "times ready after $SECONDS s"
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
ZGlmZiAtLWdpdCBhL3ZsaWIvdi9kcml2ZXIvZHJpdmVyLnYgYi92bGliL3YvZHJpdmVyL2RyaXZlci52CmluZGV4IDA4YjIzYmQ4MzI2NzU2MmZlZDEyNzFi
NDBiOGFjNzRjNTk2NTQ5OWYuLmU3OTQ3MjQ5NmMyM2FiYzdmMjNlMGE0MTIyNWIzNTQ2YjIwZDBjNDkgMTAwNjQ0Ci0tLSBhL3ZsaWIvdi9kcml2ZXIvZHJp
dmVyLnYKKysrIGIvdmxpYi92L2RyaXZlci9kcml2ZXIudgpAQCAtMTgwOTcsNiArMTgwOTcsMTQgQEAgcHViIGZuIHJ1bihhcmdzIFtdc3RyaW5nKSB7CiAJ
CWlmICFidWlsZGluZ192ICYmICF1c2VzX2dlbmVyaWNzICYmIGFzdF9jb250YWluc19zcWxfZXhwcihhKSB7CiAJCQl1c2VzX2dlbmVyaWNzID0gdHJ1ZQog
CQl9CisJCS8vIEEgYnVpbGQgdGhhdCBjb21waWxlcyBhIG1vZHVsZSBkZWNsYXJlcyBldmVyeSBmdW5jdGlvbiBvZiB0aGUgY2FjaGVkIG1vZHVsZXMgaW4K
KwkJLy8gaXRzIEMgZmlsZSwgc28gYSBnZW5lcmljIHR5cGUgdGhhdCBvbmUgb2YgdGhlbSBuYW1lcyBpcyBuZWVkZWQgZXZlbiBpZiB0aGUKKwkJLy8gcHJv
Z3JhbSBkb2VzIG5vdCByZWFjaCB0aGUgZnVuY3Rpb24uCisJCWlmICFidWlsZGluZ192ICYmICF1c2VzX2dlbmVyaWNzICYmIGNhY2hlX3N0YXRlLm1hbmFn
ZXIuZW5hYmxlZAorCQkJJiYgY2FjaGVfc3RhdGUucGFyc2VkX2Zyb21fc291cmNlLmxlbiA+IDAKKwkJCSYmIG1hcmt1c2VkLmNhY2hlZF9zaWduYXR1cmVz
X3VzZV9nZW5lcmljcygmcHJlX3RjKSB7CisJCQl1c2VzX2dlbmVyaWNzID0gdHJ1ZQorCQl9CiAJCS8vIE1hcmt1c2VkIGRpc3Rpbmd1aXNoZXMgcmVhY2hh
YmxlIGdlbmVyaWMgY2FsbHMvdHlwZXMgZnJvbSBnZW5lcmljIHRlbXBsYXRlcwogCQkvLyB0aGF0IG1lcmVseSBjYW1lIGFsb25nIHdpdGggYW4gaW1wb3J0
ZWQgbW9kdWxlIChub3RhYmx5IHN5bmMgYW5kIHJhbmQpLgogCQlza2lwX3RyYW5zZm9ybV9nZW5lcmljcyA9IChidWlsZGluZ192ICYmIGJhY2tlbmQgIT0g
J2FtZDY0JykgfHwgIXVzZXNfZ2VuZXJpY3MKZGlmZiAtLWdpdCBhL3ZsaWIvdi9tYXJrdXNlZC9tYXJrdXNlZC52IGIvdmxpYi92L21hcmt1c2VkL21hcmt1
c2VkLnYKaW5kZXggMDJjZTE5YWMwODI3ODFmNzRmYmE2MjU2YjQzYTEwNDcxNjVjNGUwOS4uZDMxOTcxMmNkMjY0NTJlOGNkZTI3MWJlNjhhN2ZlMzA3Nzc2
NTQ5NCAxMDA2NDQKLS0tIGEvdmxpYi92L21hcmt1c2VkL21hcmt1c2VkLnYKKysrIGIvdmxpYi92L21hcmt1c2VkL21hcmt1c2VkLnYKQEAgLTU2NDgsNiAr
NTY0OCwzNyBAQCBmbiAoYyAmQ2FsbENvbGxlY3RvcikgbmFtZWRfdHlwZV91c2VzX2NvbmNyZXRlX2dlbmVyaWNzKG5hbWVfaWQgdTMyKSBib29sIHsKIAly
ZXR1cm4gYmFzZV9uYW1lX2lkIGluIGMudGMuc3RydWN0X2dlbmVyaWNfcGFyYW1zIHx8IGJhc2VfbmFtZV9pZCBpbiBjLnRjLnN1bV9nZW5lcmljX3BhcmFt
cwogfQogCisvLyBjYWNoZWRfc2lnbmF0dXJlc191c2VfZ2VuZXJpY3MgcmVwb3J0cyB3aGV0aGVyIGEgZnVuY3Rpb24gdGhhdCB3YXMgcmVhZCBmcm9tIGEg
Y2FjaGVkCisvLyBtb2R1bGUgaGVhZGVyIG5hbWVzIGEgY29uY3JldGUgZ2VuZXJpYyB0eXBlIChgZm4gZigpIEJveFtpbnRdYCkuIFJlYWNoYWJpbGl0eSBk
b2VzIG5vdAorLy8gdGVsbDogYSBoZWFkZXIgaGFzIHRoZSBkZWNsYXJhdGlvbnMgb2YgYWxsIGZ1bmN0aW9ucyBvZiBpdHMgbW9kdWxlLgorcHViIGZuIGNh
Y2hlZF9zaWduYXR1cmVzX3VzZV9nZW5lcmljcyh0YyAmdHlwZXMuVHlwZUNoZWNrZXIpIGJvb2wgeworCWlmIHRjLnN0cnVjdF9nZW5lcmljX3BhcmFtcy5s
ZW4gPT0gMCAmJiB0Yy5zdW1fZ2VuZXJpY19wYXJhbXMubGVuID09IDAgeworCQlyZXR1cm4gZmFsc2UKKwl9CisJYyA6PSBDYWxsQ29sbGVjdG9yeyB0Yzog
dGMgfQorCWZvciBuYW1lLCByZXQgaW4gdGMuZm5fcmV0X3R5cGVzIHsKKwkJaWYgYy5wYXJzZWRfdHlwZV91c2VzX2NvbmNyZXRlX2dlbmVyaWNzKHJldCwg
MCkgJiYgaXNfY2FjaGVkX2NvbmNyZXRlX2ZuKHRjLCBuYW1lKSB7CisJCQlyZXR1cm4gdHJ1ZQorCQl9CisJfQorCWZvciBuYW1lLCBwYXJhbXMgaW4gdGMu
Zm5fcGFyYW1fdHlwZXMgeworCQlmb3IgcGFyYW0gaW4gcGFyYW1zIHsKKwkJCWlmIGMucGFyc2VkX3R5cGVfdXNlc19jb25jcmV0ZV9nZW5lcmljcyhwYXJh
bSwgMCkgJiYgaXNfY2FjaGVkX2NvbmNyZXRlX2ZuKHRjLCBuYW1lKSB7CisJCQkJcmV0dXJuIHRydWUKKwkJCX0KKwkJfQorCX0KKwlyZXR1cm4gZmFsc2UK
K30KKworLy8gR2VuZXJpYyBmdW5jdGlvbnMgYW5kIHRoZSBtZXRob2RzIG9mIGdlbmVyaWMgdHlwZXMgaGF2ZSBubyBDIGRlY2xhcmF0aW9uIG9mIHRoZWly
IG93bi4KKy8vIFRoZSBzaWduYXR1cmUgdGFibGVzIGFsc28gaGF2ZSB0aGUgQyBuYW1lIG9mIGVhY2ggZnVuY3Rpb24gKGBib3hlc19fZmlyc3RgKSwgd2hp
Y2gKKy8vIGBmbl9nZW5lcmljX3BhcmFtc2AgZG9lcyBub3Qga25vdywgc28gb25seSB0aGUgViBuYW1lIGNvdW50cy4KK2ZuIGlzX2NhY2hlZF9jb25jcmV0
ZV9mbih0YyAmdHlwZXMuVHlwZUNoZWNrZXIsIG5hbWUgc3RyaW5nKSBib29sIHsKKwlyZXR1cm4gbmFtZSBpbiB0Yy52X2ZuX3NlbWFudGljX25hbWVzICYm
IG5hbWUgIWluIHRjLmZuX2dlbmVyaWNfcGFyYW1zICYmICFuYW1lLmNvbnRhaW5zKCdbJykKKwkJJiYgKHRjLmZuX3R5cGVfZmlsZXNbbmFtZV0gb3IgeyAn
JyB9KS5lbmRzX3dpdGgoJy52aCcpCit9CisKIGZuIChjICZDYWxsQ29sbGVjdG9yKSBzdHJ1Y3RfZGVjbF9pbmZvX3dpdGhfaW1wb3J0cyhuYW1lX2lkIHUz
MiwgY3VyX21vZHVsZSBzdHJpbmcsIGltcG9ydHMgbWFwW3N0cmluZ11zdHJpbmcpID9TdHJ1Y3REZWNsSW5mbyB7CiAJaWYgaW5mbyA6PSBjLnN0cnVjdF9k
ZWNsX2luZm8obmFtZV9pZCwgY3VyX21vZHVsZSkgeyByZXR1cm4gaW5mbyB9CiAJaWYgIWZsYXQuc291cmNlX3R5cGVfc2hhcGUobmFtZV9pZCkuaGFzKC5k
b3R0ZWQpIHsgcmV0dXJuIG5vbmUgfQpkaWZmIC0tZ2l0IGEvdmxpYi92L3RyYW5zZm9ybS9tb25vbW9ycGhpemUudiBiL3ZsaWIvdi90cmFuc2Zvcm0vbW9u
b21vcnBoaXplLnYKaW5kZXggZjc0NWE2ZTZkODg4MmNmNzQ2Yjk5YmQ0YzVmYjVlMTUyNGZlZGMzNC4uYmQ0OGE5YTE2ZTIwM2JmM2Q0NjQ4NGQ5NDQ1OGNj
ZGRhMDFkNmJmMCAxMDA2NDQKLS0tIGEvdmxpYi92L3RyYW5zZm9ybS9tb25vbW9ycGhpemUudgorKysgYi92bGliL3YvdHJhbnNmb3JtL21vbm9tb3JwaGl6
ZS52CkBAIC00MDU5LDYgKzQwNTksMTIgQEAgZm4gKG11dCB0IFRyYW5zZm9ybWVyKSBjb2xsZWN0X2dlbmVyaWNfc3RydWN0X3NwZWNfZnJvbV90eXBlKHR5
cF9pZCB1MzIsIG1vZHVsZV8KIAkJfQogCQlyZXR1cm4KIAl9CisJaWYgc3ludGF4LnR1cGxlX2xpa2UoKSAmJiBzeW50YXgudHVwbGVfY29udGFpbnNfY29t
bWEoKSB7CisJCWZvciBwYXJ0IGluIHN5bnRheC50dXBsZV9jb21wb25lbnRzKCkgeworCQkJdC5jb2xsZWN0X2dlbmVyaWNfc3RydWN0X3NwZWNfZnJvbV90
eXBlKHBhcnQsIG1vZHVsZV9uYW1lLCBmaWxlX25hbWUsIGRlY2xzLCBtdXQgc3BlY3MpCisJCX0KKwkJcmV0dXJuCisJfQogCWlmICFzaGFwZS5oYXMoLmJy
YWNrZXRlZCkgewogCQkvLyBBIGZsYXR0ZW5lZCBjb25jcmV0ZSBnZW5lcmljIG5hbWUgYWx3YXlzIGluY2x1ZGVzIHRoZSBzZXBhcmF0b3IgYmVmb3JlCiAJ
CS8vIGl0cyB0eXBlIHN1ZmZpeC4gT3JkaW5hcnkgc2NhbGFyIGFuZCBxdWFsaWZpZWQgbmFtZXMgY2Fubm90IGJlIHNwZWNzLgpAQCAtNDE5Nyw2ICs0MjAz
LDEyIEBAIGZuIChtdXQgdCBUcmFuc2Zvcm1lcikgY29sbGVjdF9nZW5lcmljX3N1bV9zcGVjX2Zyb21fdHlwZSh0eXBfaWQgdTMyLCBtb2R1bGVfbmFtCiAJ
CX0KIAkJcmV0dXJuCiAJfQorCWlmIHN5bnRheC50dXBsZV9saWtlKCkgJiYgc3ludGF4LnR1cGxlX2NvbnRhaW5zX2NvbW1hKCkgeworCQlmb3IgcGFydCBp
biBzeW50YXgudHVwbGVfY29tcG9uZW50cygpIHsKKwkJCXQuY29sbGVjdF9nZW5lcmljX3N1bV9zcGVjX2Zyb21fdHlwZShwYXJ0LCBtb2R1bGVfbmFtZSwg
ZmlsZV9uYW1lLCBkZWNscywgbXV0IHNwZWNzKQorCQl9CisJCXJldHVybgorCX0KIAlpZiAhc2hhcGUuaGFzKC5icmFja2V0ZWQpIHx8ICFzeW50YXguZ2Vu
ZXJpY19hcHBfdmFsaWQoKSB7IHJldHVybiB9CiAJZm9yIGFyZyBpbiBzeW50YXguZ2VuZXJpY19hcHBfYXJncygpIHsKIAkJdC5jb2xsZWN0X2dlbmVyaWNf
c3VtX3NwZWNfZnJvbV90eXBlKGFyZywgbW9kdWxlX25hbWUsIGZpbGVfbmFtZSwgZGVjbHMsIG11dCBzcGVjcykK
