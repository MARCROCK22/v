# Counts the writes to a narrowed name: in the repository, each read of an element that a check narrowed (`l[i]`, `m[key].field`),
# and if a write to the list or to the index comes between the check and the read. The patch only prints these reads.
root=$PWD; export root; mkdir -p warm fe
python3 -I - > all-targets.txt <<'P'
import os, re
os.chdir('new')
def vs(d): return [f for f in sorted(os.listdir(d)) if f.endswith('.v')]
seen = set()
def add(k, t):
    if t not in seen: seen.add(t); (t == 'cmd/v' or has_literal(t)) and print(k, t)
def programs(top):
    for p, ds, fs in os.walk(top):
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
LIT = re.compile(r"\][.\w]*\)?[ \t]*(?:!=|==)[ \t]*none|\][.\w]*[ \t]+!?is[ \t]+[\[\w]|\bmatch[ \t]+(?:mut[ \t]+)?\w[.\w]*\[[^\n]*\][.\w]*[ \t]*\{", re.M)
def has_literal(t):
    fs = [os.path.join(t, f) for f in vs(t) if not f.endswith('_test.v')] if os.path.isdir(t) else [t]
    return any(LIT.search(open(f, errors='replace').read()) for f in fs)
add('prog', 'cmd/v')
for top in ('cmd/tools', 'examples', 'tutorials', 'bench'): programs(top)
# checker/tests, parser/tests and scanner/tests hold error samples: compiler_errors_test.v compares their output
for p, ds, fs in os.walk('vlib'):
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
cp all-targets.txt targets.txt; echo "$(wc -l < targets.txt) targets that narrow an element"; cut -d' ' -f1 targets.txt | sort | uniq -c
# a program with known reads: the count is worth something only if they are printed
mkdir -p control; cat > control/main.v <<'P'
struct Item {
	name string
}

fn main() {
	mut l := [?int(1), ?int(2)]
	mut items := [?Item(Item{'a'})]
	mut i := 0
	if l[0] != none {
		println(l[0])
	}
	if l[0] != none {
		l = [?int(3)]
		println(l[0])
	}
	l = [?int(1), ?int(2)]
	if l[i] != none {
		i++
		println(l[i])
	}
	i = 0
	if l[i] != none {
		l[1] = 5
		l[i + 1] = 6
		println(l[i])
	}
	if items[i] != none {
		items.clear()
		println(items.len)
	}
}
P
VTMP=$root/fe VCACHE=$root/warm VCOLORS=never "$NEWV" -check control/main.v > "$RESULT/control.txt" 2>&1; echo "control rc=$?"; grep -a '^ELEMENT-READ' "$RESULT/control.txt" | sort -u | sed 's/^/  /'
one() { k=$1; t=$2; o=; [ "$k" = mod ] && o=-shared; id=$(echo "$t" | tr / _); mkdir -p "$root/fe/$id"
  (cd "$root/new" && VTMP=$root/fe/$id VCACHE=$root/warm VCOLORS=never timeout -k 5 240 "$NEWV" -enable-globals $o -check "$t") > "$root/fe/$id/out.txt" 2>&1 < /dev/null; r=$?
  grep -a '^ELEMENT-READ' "$root/fe/$id/out.txt" | sort -u > "$root/fe/$id/reads"
  if [ $r = 0 ]; then echo "ok $k $t reads=$(wc -l < "$root/fe/$id/reads")"; else echo "fails $k $t rc=$r :: $(grep -a 'error:' "$root/fe/$id/out.txt" | head -1 | cut -c1-160)"; fi; }
export -f one; export NEWV
xargs -P 5 -L 1 bash -c 'one $0 $1' < targets.txt > "$RESULT/targets.txt" 2>&1
echo "took $SECONDS s"; cut -d' ' -f1,2 "$RESULT/targets.txt" | sort | uniq -c; echo "== targets that fail"; grep -a '^fails' "$RESULT/targets.txt" | head -40
cat fe/*/reads | sed "s#$root/new/##g" | sort -u > "$RESULT/reads.txt"
echo "== different reads of a narrowed element, by the write before them (- = none)"; cut -f2 "$RESULT/reads.txt" | sort | uniq -c
echo "== reads after a write"; awk -F'\t' '$2 != "-"' "$RESULT/reads.txt" | cut -f2- | head -200
exit 0
