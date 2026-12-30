#!/usr/bin/env bash
# 38930 version 4 (only strings without an owner): the cases of the review and of the author, and one program for each way in
# which a captured value leaves a closure, with the base and the patched ownership compiler. A case that is right or only leaks
# on the base and is wrong with the patch fails the run (WORSE). Then the C without -ownership, and the tests near the change.
here=$(cd "$(dirname "$0")" && pwd); source new/.forkci/config; export RESULT; root=$PWD; t0=$SECONDS
export S=$here/probes/scripts
for w in base new; do (cd "$root/$w" && ./v -d ownership -gc none -prealloc -o "$root/$w/v_own" cmd/v > "$RESULT/own_$w.log" 2>&1 || { echo "OWN BUILD FAILED: $w"; head -c 6000 "$RESULT/own_$w.log"; }) & done; wait
echo "compilers after $((SECONDS-t0))s"
run() { CASES=$here/probes/$1 SHOW="$4" bash "$S/matrix.sh" "$2_$1_$3" "$root/$2/v_own" "-$3"; }
export SHOW_WAYS='w_ret2_dyn w_elem_dyn w_outer_dyn w_nested_dyn w_manual_dyn w_lambda_dyn'
for w in base new; do run matrix $w ownership 'x_issue ret_elements_lit v_struct_before stored_field_dyn manual_returned' & run ways $w ownership "$SHOW_WAYS" & done; wait
for w in base new; do run matrix $w autofree '' & done; wait
echo "matrices after $((SECONDS-t0))s"
python3 - "$RESULT" <<'PY'
import sys
r=sys.argv[1]
def read(n):
    d={}
    for l in open(f'{r}/matrix_{n}.txt'):
        k,_,v=l.rstrip('\n').partition(' '); d[k]=v
    return d
def cls(v):
    if v is None: return 'missing'
    for k,c in (('clean','clean'),('leaks','leaks'),('REJECTED','rejected')):
        if v.startswith(k): return c
    return 'wrong'
worse=[]
for s,m in (('matrix','ownership'),('ways','ownership'),('matrix','autofree')):
    b,n=read(f'base_{s}_{m}'),read(f'new_{s}_{m}'); t={}
    for k in sorted(set(b)|set(n)): t.setdefault((cls(b.get(k)),cls(n.get(k))),[]).append(k)
    print(f'=== {s} -{m}: base -> patched')
    for (x,y),ks in sorted(t.items()): print(f'{x} -> {y}: {len(ks)}'+('' if x==y and y in('clean','leaks') else ' '+' '.join(ks)))
    for (x,y),ks in sorted(t.items()):
        if y in ('wrong','missing') or (y=='rejected' and x!='rejected') or m=='autofree' and x!=y:
            if x==y=='wrong' and s=='ways': continue
            for k in ks: print(f'  DETAIL {k}: {str(b.get(k))[:150]} || {str(n.get(k))[:260]}')
            if x in ('clean','leaks'): worse+=ks
    if m=='ownership':
        for k in t.get(('clean','leaks'),[]): print(f'  NEW LEAK {k}: {n[k][:200]}')
        strings=[k for k in n if k.split('_')[-1] in ('dyn','lit','opt','pdyn','plit') and cls(n[k])=='wrong']
        print(f'  STRINGS STILL WRONG ({s}): '+' '.join(sorted(strings)))
print('WORSE: '+(' '.join(worse) or 'none'))
open(f'{r}/worse.txt','w').write(' '.join(worse))
PY
# The C that both compilers give for the same sources must be the same without -ownership.
c=$(mktemp -d); mkdir "$c/all"; cp "$here"/probes/matrix/*.v "$c/all/"; cp "$here"/probes/ways/w_*.v "$c/all/"; rm -f "$c/all/y_generic.v"; printf "Module { name: 'm' }\n" > "$c/all/v.mod"
# Leave out the cases that the base rejects in one of the modes that are compared.
mainv() { { echo 'module main'; echo; echo 'fn main() {'; for f in "$c"/all/*.v; do k=$(basename "$f" .v); case $k in common|main) ;; *) echo "	case_$k(1)";; esac; done; echo '}'; } > "$c/main.v"; mv "$c/main.v" "$c/all/main.v"; }
prune() { m=$1; for i in 1 2 3 4 5; do mainv
  VTMP=$c VCACHE=$c/prune timeout 300 "$root/base/${m%% *}" ${m#* } -gc none -nocolor -message-limit 1000 -o "$c/prune.c" "$c/all" > "$c/prune.log" 2>&1 && break
  bad=$(grep -a ': error: ' "$c/prune.log" | grep -aoE '[a-z_A-Z0-9]+\.v:[0-9]+' | sed 's/\.v:.*//' | sort -u | grep -vE '^(common|main)$'); echo "left out for $m: $(echo $bad)"
  [ -n "$bad" ] || { head -c 1500 "$c/prune.log"; break; }; for k in $bad; do rm -f "$c/all/$k.v"; done; done; mainv; }
prune 'v -enable-globals'; prune 'v_own -autofree'
norm() { sed -E "s#/(base|new)/#/X/#g; s#$c/(base|new)#T#g; s/__discard_[0-9]+/__discard_N/g; s/\"[0-9a-f]{7}\", 7\)/\"HASH\", 7)/g; /zoneinfo\.zip/d" "$1" > "$1.n"; }
cmpc() { # name, compiler file, flags, source
  for w in base new; do (mkdir -p "$c/$w$1"; VTMP=$c/$w$1 VCACHE=$c/$w$1/c timeout 300 "$root/$w/$2" $3 -gc none -nocolor -o "$c/$w$1.c" "$4" > "$c/$w$1.log" 2>&1 || echo "C of $1 with $w: rc=$? $(grep -a -m2 error: "$c/$w$1.log" | cut -c1-200)"; [ ! -f "$c/$w$1.c" ] || norm "$c/$w$1.c") & done; wait
  if [ ! -s "$c/base$1.c.n" ] || [ ! -s "$c/new$1.c.n" ]; then echo "C-MISSING $1"; elif cmp -s "$c/base$1.c.n" "$c/new$1.c.n"; then echo "C-SAME $1 ($(wc -l < "$c/new$1.c.n") lines)"; else echo "C-DIFFERS $1"; diff "$c/base$1.c.n" "$c/new$1.c.n" | head -12 | cut -c1-220; fi; }
cmpc plain v '-no-parallel' "$c/all"; cmpc plainpar v '' "$c/all"; cmpc autofree v_own '-autofree -no-parallel' "$c/all"; cmpc autofreeplain v '-autofree -no-parallel' "$c/all"
# The compiler with the ownership checks rejects more of them without a flag, so this comparison comes after the others.
prune 'v_own -enable-globals'; cmpc ownnoflag v_own '-no-parallel' "$c/all"
for t in $CSRC; do cmpc "$(basename "$t" .v)" v '-no-parallel' "$root/base/$t"; done
echo "C after $((SECONDS-t0))s"
noci="env -u GITHUB_JOB -u CI -u GITHUB_ACTIONS"; export VJOBS=4 VTEST_HIDE_OK=1 VTEST_TIMEOUT=900
export VTEST_FAILED_LIST=$RESULT/near-failed.txt; : > "$VTEST_FAILED_LIST"
(cd new && $noci timeout 1500 "$NEWV" -silent test $NEAR > "$RESULT/near.log" 2>&1; echo "NEAR rc=$?: $NEAR"; grep -a Summary "$RESULT/near.log" | tail -1)
sort -u "$VTEST_FAILED_LIST" > near-list; unset VTEST_FAILED_LIST; bad=0; [ ! -s "$RESULT/worse.txt" ] || bad=1
mine=vlib/v/tests/ownership_closure_capture_regular_string_test.v
# What fails, without the names of the temporary folders: the base must fail in the same way.
why() { grep -aE '^ *> assert|error:|panic|FAIL: |[Ll]eft value|[Rr]ight value|free\(\)|signal' "$1" | sed -E 's#/[^ :]*/##g; s/tsession_[^ ]*//g; s/  +/ /g'; }
while read -r f; do [ -n "$f" ] || continue; f="vlib/${f#*vlib/}"; l=$RESULT/near.$(basename "$f" .v)
  (cd new && $noci timeout 600 "$NEWV" -silent test "$f") < /dev/null > "$l.new.log" 2>&1; rn=$?; rb=absent
  [ ! -f "base/$f" ] || { (cd base && $noci timeout 600 "$BASEV" -silent test "$f") < /dev/null > "$l.base.log" 2>&1; rb=$?; }
  k=NEW; [ $rn = 0 ] && k=ONCE; [ $rn != 0 ] && [ "$rb" != 0 ] && [ "$rb" != absent ] && [ "$f" != "$mine" ] && k=PREEXISTING
  if [ $k = PREEXISTING ]; then if cmp -s <(why "$l.new.log") <(why "$l.base.log"); then k=PREEXISTING-SAME; else k=OTHER-REASON; fi; fi
  case $k in NEW|OTHER-REASON) bad=1;; esac; echo "NEAR-FAIL-$k new=$rn base=$rb $f"
  for w in base new; do [ ! -f "$l.$w.log" ] || why "$l.$w.log" | head -8 | cut -c1-260 | sed "s/^/  $w: /"; done; done < near-list
# The new test stops at its first wrong assertion: when it fails, run each of its functions alone.
if grep -q "$(basename "$mine")" near-list; then grep -oE '^fn test_[a-z_0-9]+' "new/$mine" | cut -c4- | while read -r t; do
  (cd new && $noci timeout 300 "$NEWV" -silent test "$mine" -run-only "$t") < /dev/null > "$RESULT/mine.$t.log" 2>&1; rc=$?; echo "MINE rc=$rc $t"; [ $rc = 0 ] || why "$RESULT/mine.$t.log" | head -5 | cut -c1-260; done; fi
# This file stops at a test that fails on the base too, so run the capture tests behind it on their own.
f=vlib/v/compiler_tests/ownership_temporaries_and_closure_captures_test.v
for t in test_autofree_nested_array_lambda_capture_can_be_regenerated_for_assertions test_aggregate_capture_checks_the_whole_source_before_transferring_it test_captured_aggregate_descendants_are_released_once test_nested_local_shadowing_remains_an_error; do for w in base new; do
  (cd $w && $noci timeout 300 "$root/$w/v" -silent test $f -run-only $t) > "$RESULT/hidden.$w.$t.log" 2>&1; rc=$?; echo "HIDDEN $w rc=$rc $t"; [ $rc = 0 ] || { [ $w = base ] || bad=1; grep -aE 'assert|error:|panic|Message' "$RESULT/hidden.$w.$t.log" | head -6 | cut -c1-300; }; done; done
echo "done after $((SECONDS-t0))s"
exit $bad
