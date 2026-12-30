# Type-checks every program and module of the repository with the patched compiler, and with the base one what fails.
root=$PWD; export root; mkdir -p warm_new warm_base fe
python3 -I - > targets.txt <<'P'
import os, re
os.chdir('new')
def vs(d): return [f for f in sorted(os.listdir(d)) if f.endswith('.v')]
seen = set()
def add(k, t):
    if t not in seen: seen.add(t); print(k, t)
add('prog', 'cmd/v')
for top in ('cmd/tools', 'examples', 'tutorials', 'bench'):
    for p, ds, fs in os.walk(top):
        if 'testdata' in p or '/tests' in p: continue
        for f in sorted(fs):
            if f.endswith('_test.v'): add('test', os.path.join(p, f))
            elif f.endswith(('.v', '.vsh')):
                s = open(os.path.join(p, f), errors='replace').read(); m = re.search(r'^module (\w+)', s, re.M)
                if m and m.group(1) != 'main': add('mod', p); continue
                mains = [g for g in vs(p) if not g.endswith('_test.v') and re.search(r'^(pub )?fn main\(', open(os.path.join(p, g), errors='replace').read(), re.M)]
                if f.endswith('.vsh') or len(mains) != 1 or p == top: add('prog', os.path.join(p, f))
                else: add('prog', p)
for p, ds, fs in os.walk('vlib'):
    if 'testdata' in p or re.match(r'vlib/v/(tests|slow_tests|checker/tests|parser/tests|legacy_tests|compiler_tests)', p) or '/tests' in p: continue
    if any(f.endswith('.v') and not f.endswith('_test.v') for f in fs): add('mod', p)
    if not p.startswith('vlib/v/'):
        for f in fs:
            if f.endswith('_test.v'): add('test', os.path.join(p, f))
P
one() { k=$1; t=$2; o=; [ "$k" = mod ] && o=-shared; id=$(echo "$t" | tr / _); mkdir -p "$root/fe/$id"
  for w in new base; do V=$NEWV; [ $w = base ] && V=$BASEV
    (cd "$root/$w" && VTMP=$root/fe/$id VCACHE=$root/warm_$w VCOLORS=never timeout -k 5 120 "$V" -enable-globals $o -check "$t") > "$root/fe/$id/$w.txt" 2>&1 < /dev/null; r=$?
    eval "r_$w=$r"; [ $w = new ] && [ $r = 0 ] && ! grep -aqE 'cannot modify constant|for. string source|expects a type name' "$root/fe/$id/new.txt" && { echo "ok $k $t"; return; }; done
  if [ "$r_base" = "$r_new" ] && [ "$(grep -ac 'error:' "$root/fe/$id/new.txt")" = "$(grep -ac 'error:' "$root/fe/$id/base.txt")" ]; then echo "fails-on-both $k $t :: $(grep -am1 'error' "$root/fe/$id/new.txt" | cut -c1-150)"
  else echo "NEW-ERROR $k $t base=$r_base new=$r_new :: $(grep -a 'error:' "$root/fe/$id/new.txt" | head -3 | cut -c1-200 | tr '\n' '#')"; fi; }
export -f one; cut -d' ' -f1 targets.txt | sort | uniq -c
xargs -P 5 -L 1 bash -c 'one $0 $1' < targets.txt > "$RESULT/falseerr.txt" 2>&1
echo "took $SECONDS s"; cut -d' ' -f1,2 "$RESULT/falseerr.txt" | sort | uniq -c; grep '^NEW-ERROR' "$RESULT/falseerr.txt"; grep -a 'fails-on-both' "$RESULT/falseerr.txt" | grep -aE 'cannot modify constant|for. string|expects a type name'; exit 0
