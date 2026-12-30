#!/usr/bin/env bash
# Generates the C of the programs and tests of the repository with the base compiler and with the patched one, from the same
# sources, and reports each target that the patch refuses, or for which the C is another one.
# SHARD=<i>/<n> in the settings: this job takes each n-th target; the n jobs together take all of them.
source new/.forkci/config; root=$PWD; export root RESULT; mkdir -p "$RESULT/cdiff"
# Both compilers work in base/: the patch also changes files of vlib/v, which many targets import.
(cd base && "$BASEV" -prod -cc gcc -o "$root/base/ob" cmd/v) > "$RESULT/build-ob.log" 2>&1 & b=$!
(cd new && "$NEWV" -prod -cc gcc -o "$root/new/on" cmd/v) > "$RESULT/build-on.log" 2>&1 & n=$!
wait $b || { echo "BUILD of the base FAILED"; tail -5 "$RESULT/build-ob.log"; exit 1; }
wait $n || { echo "BUILD with the patch FAILED"; tail -5 "$RESULT/build-on.log"; exit 1; }
cp new/on base/on; BH=$(base/ob version | awk '{print $NF}'); NH=$(base/on version | awk '{print $NF}'); export BH NH
echo "compilers $BH and $NH after $SECONDS s"
python3 -I - > all-targets.txt <<'P'
import os, re
os.chdir('base')
seen = set()
def add(t):
    if t not in seen: seen.add(t); print(t)
def mains(p): return [g for g in sorted(os.listdir(p)) if g.endswith('.v') and not g.endswith('_test.v') and re.search(r'^(pub )?fn main\(', open(os.path.join(p, g), errors='replace').read(), re.M)]
add('cmd/v')
for top in ('cmd/tools', 'examples', 'bench'):
    for p, ds, fs in os.walk(top):
        ds.sort()
        for f in sorted(fs):
            q = os.path.join(p, f)
            if f.endswith('_test.v'): add(q)
            elif f.endswith('.v'):
                m = re.search(r'^module (\w+)', open(q, errors='replace').read(), re.M)
                if m and m.group(1) != 'main': continue
                add(q if len(mains(p)) != 1 or p == top else p)
for p, ds, fs in os.walk('vlib'):
    ds.sort()
    if re.match(r'vlib/v/(checker|parser|scanner)/', p) or '/testdata' in p: continue
    for f in sorted(fs):
        if f.endswith('_test.v'): add(os.path.join(p, f))
P
awk -v i="${SHARD%/*}" -v n="${SHARD#*/}" 'NR % n == i % n' all-targets.txt > targets.txt
echo "$(wc -l < targets.txt) targets of $(wc -l < all-targets.txt), part $SHARD"
gen() { # <compiler> <name of the result> : the same output path for both compilers, it can be a part of the C
  rm -f "$d/x.c"; (cd "$root/base" && VTMP=$d/tmp VCACHE=$d/tmp VCOLORS=never timeout -k 5 170 "./$1" -enable-globals -no-parallel -nocache -o "$d/x.c" "$t") > "$d/$2.log" 2>&1 < /dev/null; r=$?
  if [ -f "$d/x.c" ]; then sed -e "s/$NH/$BH/g" -e 's#base/on\b#base/ob#g' "$d/x.c" > "$d/$2.c"; else : > "$d/$2.c"; fi; return $r; }
one() { t=$1; k=$(echo "$t" | tr / _); d=$root/c/$k; mkdir -p "$d/tmp"
  gen ob b; rb=$?; gen on n; rn=$?; v=same
  if [ $rb != 0 ] && [ $rn != 0 ]; then v=fails-on-both
    grep -a 'error:' "$d/b.log" | sort -u > "$d/b.err"; grep -a 'error:' "$d/n.log" | sort -u > "$d/n.err"
    cmp -s "$d/b.err" "$d/n.err" || { v=OTHER-ERROR; diff "$d/b.err" "$d/n.err" | head -40 > "$RESULT/cdiff/$k.diff"; }
  elif [ $rb != $rn ]; then v=REFUSED; [ $rn = 0 ] && v=ACCEPTED; { tail -15 "$d/b.log"; echo ----; tail -15 "$d/n.log"; } > "$RESULT/cdiff/$k.diff"
  elif ! [ -s "$d/b.c" ]; then v=no-c
  elif ! cmp -s "$d/b.c" "$d/n.c"; then v=OTHER-C; gen ob b2; cmp -s "$d/b.c" "$d/b2.c" || v=unstable
    diff "$d/b.c" "$d/n.c" > "$d/diff"; head -80 "$d/diff" | cut -c1-400 > "$RESULT/cdiff/$k.diff"; v="$v lines=$(grep -c '^[<>]' "$d/diff")"; fi
  echo "$v rc=$rb/$rn $t"; rm -f "$d/x.c" "$d/b.c" "$d/n.c" "$d/b2.c" "$d/diff"; }
export -f one gen
timeout 2400 xargs -P 5 -I{} bash -c 'one "$1"' _ {} < targets.txt > "$RESULT/count.txt" 2>&1; x=$?; [ $x = 0 ] || echo "xargs rc=$x (124: not all targets were compared)"
echo "$(grep -acE ' rc=[0-9]+/[0-9]+ ' "$RESULT/count.txt") of $(wc -l < targets.txt) compared after $SECONDS s"; grep -a ' rc=' "$RESULT/count.txt" | awk '{print $1}' | sort | uniq -c
echo "== a result that is not the same"; grep -aE '^(REFUSED|ACCEPTED|OTHER-ERROR|OTHER-C|unstable|no-c) ' "$RESULT/count.txt" | sort | head -200
echo "== other lines"; grep -av ' rc=' "$RESULT/count.txt" | head -20
if grep -aq '^REFUSED ' "$RESULT/count.txt"; then exit 1; fi
[ $x = 0 ]
