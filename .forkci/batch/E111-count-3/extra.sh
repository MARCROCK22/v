# Type-checks a share (PART of PARTS) of the programs, modules and tests of the repository with the patched compiler, and
# with the base one what fails: the places that would become an error. COUNT lines are forms that stay accepted.
PART=3 PARTS=4
root=$PWD; export root; mkdir -p warm_new warm_base fe
(cd new && "$NEWV" -prod -cc gcc -o vcount cmd/v) > "$RESULT/build-prod.log" 2>&1 && NEWV=$root/new/vcount || tail -5 "$RESULT/build-prod.log"; export NEWV
echo "compiler $NEWV after $SECONDS s"
python3 -I - > all-targets.txt <<'P'
import os, re
os.chdir('new')
def vs(d): return [f for f in sorted(os.listdir(d)) if f.endswith('.v')]
seen = set()
def add(k, t):
    if t not in seen: seen.add(t); print(k, t)
def programs(top):
    for p, ds, fs in os.walk(top):
        ds.sort()
        for f in sorted(fs):
            q = os.path.join(p, f)
            if f.endswith('_test.v') or f.endswith('_test.vv'): add('test', q)
            elif f.endswith('.vv'): add('prog', q)
            elif f.endswith(('.v', '.vsh')):
                s = open(q, errors='replace').read(); m = re.search(r'^module (\w+)', s, re.M)
                if m and m.group(1) != 'main': add('mod', p); continue
                mains = [g for g in vs(p) if not g.endswith('_test.v') and re.search(r'^(pub )?fn main\(', open(os.path.join(p, g), errors='replace').read(), re.M)]
                if f.endswith('.vsh') or len(mains) != 1 or p == top: add('prog', q)
                else: add('prog', p)
add('prog', 'cmd/v')
for top in ('cmd/tools', 'examples', 'tutorials', 'bench'): programs(top)
# checker/tests, parser/tests and scanner/tests hold error samples: compiler_errors_test.v compares their output
for p, ds, fs in os.walk('vlib'):
    ds.sort()  # the same list in each job: each one takes a part of it
    if re.match(r'vlib/v/(checker|parser|scanner|preludes)/?(tests)?', p) and '/tests' in p: continue
    if re.match(r'vlib/v/(tests|slow_tests|legacy_tests|compiler_tests)(/|$)', p) or '/testdata' in p or '/tests' in p:
        for f in sorted(fs):
            q = os.path.join(p, f)
            if f.endswith(('_test.v', '_test.vv')): add('test', q)
            elif f.endswith('.vv'): add('prog', q)
        if any(f.endswith('.v') and not f.endswith('_test.v') for f in fs):
            s = ''.join(open(os.path.join(p, f), errors='replace').read() + '\n' for f in vs(p) if not f.endswith('_test.v'))
            add('prog' if re.search(r'^(pub )?fn main\(', s, re.M) else 'mod', p)
        continue
    if any(f.endswith('.v') and not f.endswith('_test.v') for f in fs): add('mod', p)
    for f in sorted(fs):
        if f.endswith('_test.v'): add('test', os.path.join(p, f))
P
awk -v n=$PARTS -v k=$PART 'NR % n == k % n' all-targets.txt > targets.txt; cp all-targets.txt "$RESULT/"; echo "list $(sha256sum < all-targets.txt | cut -c1-16)"; echo "$(wc -l < all-targets.txt) targets, $(wc -l < targets.txt) here"; cut -d' ' -f1 targets.txt | sort | uniq -c
MSG='cannot modify constant|mutable reference to|expects a type name or variable name|for. string source|is immutable, declare it'; export MSG
one() { k=$1; t=$2; o=; [ "$k" = mod ] && o=-shared; id=$(echo "$t" | tr / _); mkdir -p "$root/fe/$id"
  for w in new base; do V=$NEWV; [ $w = base ] && V=$BASEV
    (cd "$root/$w" && VTMP=$root/fe/$id VCACHE=$root/warm_$w VCOLORS=never timeout -k 5 180 "$V" -enable-globals $o -check "$t") > "$root/fe/$id/$w.all" 2>&1 < /dev/null; r=$?; eval "r_$w=$r"
    grep -av '^COUNT ' "$root/fe/$id/$w.all" > "$root/fe/$id/$w.txt"; [ $w = new ] && grep -a '^COUNT ' "$root/fe/$id/new.all" | sed "s#$root/new/##"
    [ $w = new ] && [ $r = 0 ] && ! grep -aqE "$MSG" "$root/fe/$id/new.txt" && { echo "ok $k $t"; return; }; done
  grep -a 'error:' "$root/fe/$id/new.txt" | sort -u > "$root/fe/$id/new.err"; grep -a 'error:' "$root/fe/$id/base.txt" | sort -u > "$root/fe/$id/base.err"
  only=$(comm -23 "$root/fe/$id/new.err" "$root/fe/$id/base.err" | cut -c1-220)
  if [ -z "$only" ] && [ "$r_base" = "$r_new" ]; then echo "fails-on-both $k $t rc=$r_new :: $(head -1 "$root/fe/$id/new.err" | cut -c1-150)"
  else echo "NEW-ERROR $k $t base=$r_base new=$r_new :: $(echo "$only" | head -4 | tr '\n' '#')"; echo "$only" | sed 's/^/NEW-PLACE /'; fi; }
export -f one
xargs -P 5 -L 1 bash -c 'one $0 $1' < targets.txt > "$RESULT/count.txt" 2>&1
echo "took $SECONDS s"; grep -aoE '^(ok|fails-on-both|NEW-ERROR) [a-z]+' "$RESULT/count.txt" | sort | uniq -c
echo "== new errors"; grep -a '^NEW-ERROR' "$RESULT/count.txt"; echo "== places"; grep -a '^NEW-PLACE .' "$RESULT/count.txt" | sort | uniq -c
echo "== errors of these kinds on both"; grep -a '^fails-on-both' "$RESULT/count.txt" | grep -aE "$MSG"
echo "== forms that stay accepted"; grep -a '^COUNT ' "$RESULT/count.txt" | sort | uniq -c | sort -k3 | head -400; exit 0
