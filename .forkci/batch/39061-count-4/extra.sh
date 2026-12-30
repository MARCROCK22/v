#!/usr/bin/env bash
# Counts the programs and tests of the repository for which the patched compiler starts again because an import takes the
# name of a module that is parsed already, compares the result of the check with the base, and measures the time of these.
# SHARD=<i>/<n> in the settings: this job takes each n-th target; the n jobs together take all of them.
source new/.forkci/config; root=$PWD; export root; mkdir -p warm_new warm_base fe
(cd new && "$NEWV" -prod -cc gcc -o vcount cmd/v) > "$RESULT/build-prod.log" 2>&1 && NEWV=$root/new/vcount || tail -5 "$RESULT/build-prod.log"; export NEWV
echo "compiler $NEWV after $SECONDS s"
python3 -I - > all-targets.txt <<'P'
import os, re
os.chdir('new')
seen = set()
def add(k, t):
    if t not in seen: seen.add(t); print(k, t)
def mains(p): return [g for g in sorted(os.listdir(p)) if g.endswith('.v') and not g.endswith('_test.v') and re.search(r'^(pub )?fn main\(', open(os.path.join(p, g), errors='replace').read(), re.M)]
for top in ('cmd/tools', 'examples', 'bench'):
    for p, ds, fs in os.walk(top):
        ds.sort()
        for f in sorted(fs):
            q = os.path.join(p, f)
            if f.endswith('_test.v'): add('test', q)
            elif f.endswith('.vsh'): add('prog', q)
            elif f.endswith('.v'):
                m = re.search(r'^module (\w+)', open(q, errors='replace').read(), re.M)
                if m and m.group(1) != 'main': continue
                add('prog', q if len(mains(p)) != 1 or p == top else p)
for p, ds, fs in os.walk('vlib'):
    ds.sort()
    if re.match(r'vlib/v/(checker|parser|scanner)/', p) or '/testdata' in p: continue
    for f in sorted(fs):
        if f.endswith('_test.v'): add('test', os.path.join(p, f))
P
awk -v i="${SHARD%/*}" -v n="${SHARD#*/}" 'NR % n == i % n' all-targets.txt > targets.txt
echo "$(wc -l < targets.txt) targets of $(wc -l < all-targets.txt), part $SHARD"
one() { k=$1; t=$2; id=$(echo "$t" | tr / _); mkdir -p "$root/fe/$id"; o="$root/fe/$id/new.txt"
  (cd "$root/new" && V3_CACHE_TRACE=1 VTMP=$root/fe/$id VCACHE=$root/warm_new VCOLORS=never timeout -k 5 180 "$NEWV" -enable-globals -check "$t") > "$o" 2>&1 < /dev/null; r=$?
  a=$(grep -a 'imports take the names of parsed modules' "$o" | sed 's/.*modules: //' | sort -u | tr '\n' ' ')
  [ $r = 0 ] && [ -z "$a" ] && { echo "ok $k $t"; return; }
  (cd "$root/base" && VTMP=$root/fe/$id VCACHE=$root/warm_base VCOLORS=never timeout -k 5 180 "$BASEV" -enable-globals -check "$t") > "$root/fe/$id/base.txt" 2>&1 < /dev/null; b=$?
  [ -z "$a" ] || echo "AGAIN $k $t names=$a base=$b new=$r"
  grep -a 'error:' "$o" | sort -u > "$root/fe/$id/new.err"; grep -a 'error:' "$root/fe/$id/base.txt" | sort -u > "$root/fe/$id/base.err"
  only=$(comm -23 "$root/fe/$id/new.err" "$root/fe/$id/base.err" | cut -c1-220 | head -4 | tr '\n' '#')
  if [ -n "$only" ] || [ $b != $r ]; then echo "NEW-ERROR $k $t base=$b new=$r :: $only"; elif [ $r != 0 ]; then echo "fails-on-both $k $t"; else echo "ok $k $t"; fi; }
export -f one
timeout 900 xargs -P 5 -L 1 bash -c 'one $0 $1' < targets.txt > "$RESULT/count.txt" 2>&1 || echo "xargs rc=$? (124: not all targets were checked)"
echo "$(grep -acE '^(ok|fails-on-both|NEW-ERROR) ' "$RESULT/count.txt") checked"; echo "took $SECONDS s"; grep -aoE '^(ok|fails-on-both|NEW-ERROR|AGAIN) [a-z]+' "$RESULT/count.txt" | sort | uniq -c
echo "== started again, by names"; grep -a '^AGAIN' "$RESULT/count.txt" | sed -E 's/.*names=([^=]*) base=.*/\1/' | sort | uniq -c
grep -a '^AGAIN' "$RESULT/count.txt" | cut -d' ' -f2- | sort | head -80
echo "== new errors"; grep -a '^NEW-ERROR' "$RESULT/count.txt"
med() { sort -n | sed -n 3p; }
echo "== time in ms, median of 5: check, and build with a full module cache"
grep -a '^AGAIN' "$RESULT/count.txt" | cut -d' ' -f3 | sort | head -4 > hits.txt; printf '%s\n' examples/hello_world.v cmd/tools/vdoctor.v >> hits.txt
while read -r t; do l="TIME $t"
  for w in base new; do V=$NEWV; [ $w = base ] && V=$BASEV
    for m in -check "-o $root/fe/p"; do (cd $w && VCACHE=$root/warm_$w "$V" -enable-globals $m "$t" > /dev/null 2>&1)
      v=$(for i in 1 2 3 4 5; do s=$(date +%s%N); (cd $w && VCACHE=$root/warm_$w "$V" -enable-globals $m "$t" > /dev/null 2>&1); echo $(( ($(date +%s%N) - s) / 1000000 )); done | med); l="$l | $w ${m%% *} $v"; done; done
  echo "$l"; done < hits.txt
exit 0
