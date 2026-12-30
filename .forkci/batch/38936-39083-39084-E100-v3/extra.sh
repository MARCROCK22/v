#!/usr/bin/env bash
# 38936-v6 with 39083, 39084 and 39143: the tests near the changes, compiler_errors_test.v, the generated C of the same sources with both compilers, and the self-build.
root=$PWD; T0=$SECONDS; d=$root/xc; mkdir -p "$d"
near() (
source new/.forkci/config; noci="env -u GITHUB_JOB -u CI -u GITHUB_ACTIONS"; export VJOBS=4 VTEST_HIDE_OK=1 VTEST_TIMEOUT=600
export VTEST_FAILED_LIST=$RESULT/near-failed.txt; : > "$VTEST_FAILED_LIST"
(cd new && $noci timeout 1800 "$NEWV" -silent test $NEAR > "$RESULT/near.log" 2>&1; echo "NEAR rc=$?: $NEAR"; grep -a Summary "$RESULT/near.log" | tail -1)
sort -u "$VTEST_FAILED_LIST" > near-list; unset VTEST_FAILED_LIST; bad=0
while read -r f; do [ -n "$f" ] || continue; f="vlib/${f#*vlib/}"
  (cd new && $noci timeout 600 "$NEWV" -silent test "$f") > "$RESULT/near.new.log" 2>&1; rn=$?; rb=absent
  [ ! -f "base/$f" ] || { (cd base && $noci timeout 600 "$BASEV" -silent test "$f") > "$RESULT/near.base.log" 2>&1; rb=$?; }
  k=NEW; [ $rn = 0 ] && k=ONCE; [ $rn != 0 ] && [ "$rb" != 0 ] && [ "$rb" != absent ] && k=PREEXISTING; [ $k = NEW ] && bad=1
  echo "NEAR-FAIL-$k new=$rn base=$rb $f"; grep -aE 'assert|error:|panic' "$RESULT/near.new.log" | head -3 | cut -c1-220; done < near-list
exit $bad
)
# The C holds commit hashes and the path of the compiler that wrote it (its length, too).
norm() { sed -E 's/\b[0-9a-f]{7,40}\b/HASH/g; s#"[^" ]*/(base|new)/(v|vn|v2|v3)"(, [0-9]+)?#"VEXE"#g' "$1" > "$1.n"; }
samec() ( # both compilers translate the sources of the base, so the C must be the same
cp "$NEWV" base/vn; cd base || exit 1; bad=0
for flags in '' -no-parallel; do for p in cmd/v cmd/tools/vfmt.v cmd/tools/vdoc examples/tetris; do [ -e "$p" ] || continue; n=$(echo "$p$flags" | tr '/. -' '____')
  for w in v vn; do VCACHE=$d/c-$w VTMP=$d/t-$w "./$w" $flags -o "$d/$n.$w.c" "$p" > "$d/$n.$w.log" 2>&1 || { echo "FAILED $w $flags $p"; head -c 300 "$d/$n.$w.log"; bad=1; }; norm "$d/$n.$w.c"; done
  if cmp -s "$d/$n.v.c.n" "$d/$n.vn.c.n"; then echo "same C: $p $flags ($(wc -c < "$d/$n.v.c") bytes)"; else bad=1; echo "DIFFERENT C: $p $flags, $(diff "$d/$n.v.c.n" "$d/$n.vn.c.n" | grep -c '^[<>]') lines"; diff "$d/$n.v.c.n" "$d/$n.vn.c.n" | head -12; fi; done; done
exit $bad
)
self() ( # new (built by the base) -> v2 -> v3, and the C that new and v2 write for the patched sources
cd new || exit 1; for s in 'v v2' 'v2 v3'; do set -- $s; VTMP=$d/t-s "./$1" -o "$2" cmd/v > "$d/self-$2.log" 2>&1 || { echo "SELF-BUILD of $2 FAILED"; head -c 600 "$d/self-$2.log"; exit 1; }; VTMP=$d/t-s "./$1" -o "$d/self-$1.c" cmd/v > "$d/self-c-$1.log" 2>&1 || exit 1; norm "$d/self-$1.c"; done
cmp -s "$d/self-v.c.n" "$d/self-v2.c.n" && echo "self-build: same C from v and v2 ($(wc -c < "$d/self-v.c") bytes)" || { echo "SELF-BUILD: DIFFERENT C, $(diff "$d/self-v.c.n" "$d/self-v2.c.n" | grep -c '^[<>]') lines"; diff "$d/self-v.c.n" "$d/self-v2.c.n" | head -12; exit 1; }
./v3 run examples/hello_world.v
)
errs() ( # compiler_errors_test.v: with the base too, if it fails. V_CI_MUSL=1 only skips the sample gg_code.vv, which needs the X11 headers.
source new/.forkci/config; export VJOBS=4 V_CI_MUSL=1 VTEST_TIMEOUT=2000 RESULT
run() { (cd "$1" && env -u GITHUB_JOB -u CI -u GITHUB_ACTIONS timeout 2000 "$2" -silent test vlib/v/compiler_errors_test.v) > "$RESULT/errors.$1.log" 2>&1; rc=$?
  echo "ERRORS $1 rc=$rc after ${SECONDS}s"; grep -a "Summary for" "$RESULT/errors.$1.log"
  grep -aoE "^(.\[[0-9A-Z]+)*FAIL +\[ *[0-9]+/[0-9]+\].*" "$RESULT/errors.$1.log" | grep -oE "vlib/[^ ]+" | sort -u > "$RESULT/errors.$1.txt"; return $rc; }
run new "$NEWV" && exit 0
run base "$BASEV"; echo "failed with the patch only:"; comm -13 "$RESULT/errors.base.txt" "$RESULT/errors.new.txt"
[ -z "$(comm -13 "$RESULT/errors.base.txt" "$RESULT/errors.new.txt")" ]
)
near; rc=$?; echo "near tests done ($((SECONDS-T0)) s)"
for s in errs samec self; do $s 2>&1 | tee "$RESULT/extra-$s.txt"; [ "${PIPESTATUS[0]}" = 0 ] || rc=1; echo "$s done ($((SECONDS-T0)) s)"; done; exit $rc
