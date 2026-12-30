python3 -I - <<'PYEOF'
import os
CFG = '''
pub struct Inner {
pub mut:
	n int
}

pub struct Limits {
pub mut:
	size  int
	sides []int
	names map[string]int
	inner Inner
	fixed [3]int
	link  &Inner = unsafe { nil }
}

pub fn (mut l Limits) grow() {
	l.size++
}

pub fn (mut l Limits) grow2[T](x T) {
	l.size++
}

pub fn (l &Limits) get() int {
	return l.size
}

pub struct State {
pub mut:
	n     int
	sides []int
}

pub fn (mut s State) bump() {
	s.n++
}

@[flag]
pub enum Flags {
	a
	b
}

pub const size = 1
pub const text = 'abc'
pub const sides = [1, 2]
pub const rows = [[1], [2]]
pub const names = {
	'a': 1
}
pub const fixed = [1, 2, 3]!
pub const limits = Limits{
	size:  1
	sides: [1, 2]
	link:  &Inner{}
}
pub const state = &State{}
pub const items = [Limits{}]
pub const flags = Flags.a
pub const queue = chan int{cap: 2}
'''
FNS = '''fn two() (int, int) {
	return 7, 8
}

fn grow_fn(mut l LIM) {
	l.size++
}

fn grow_ref(mut l &LIM) {
	l.size++
}

fn read_ref(l &LIM) int {
	return l.size
}

fn read_val(l LIM) int {
	return l.size
}

fn bump_fn(mut s STA) {
	s.n++
}

fn inner_fn(mut i INN) {
	i.n++
}

fn push_fn(mut a []int) {
	a << 5
}

fn set_fn(mut m map[string]int) {
	m['q'] = 5
}

fn inc_fn(mut i int) {
	i++
}

fn gen_fn[T](mut x T) {
	x = x
}'''
F = '''size = 3 ~~ Q.size = 3
size += 1 ~~ Q.size += 1
size++ ~~ Q.size++
sides << 3 ~~ Q.sides << 3
sides << [3,4] ~~ Q.sides << [3, 4]
sides[0] = 9 ~~ Q.sides[0] = 9
sides[0]++ ~~ Q.sides[0]++
sides[0] += 1 ~~ Q.sides[0] += 1
sides = [] ~~ Q.sides = [5]
rows[0][0] = ~~ Q.rows[0][0] = 5
rows[0] << 5 ~~ Q.rows[0] << 5
names['b'] = ~~ Q.names['b'] = 2
names['a']++ ~~ Q.names['a']++
fixed[0] = ~~ Q.fixed[0] = 2
limits.size = ~~ Q.limits.size = 3
limits.size++ ~~ Q.limits.size++
limits.sides << ~~ Q.limits.sides << 3
limits.sides[0] = ~~ Q.limits.sides[0] = 3
limits.names['x'] = ~~ Q.limits.names['x'] = 3
limits.inner.n = ~~ Q.limits.inner.n = 3
limits.link.n = ~~ Q.limits.link.n = 3
limits.fixed[0] = ~~ Q.limits.fixed[0] = 3
items[0].size = ~~ Q.items[0].size = 3
(limits).size = ~~ (Q.limits).size = 3
limits = ~~ Q.limits = CLimits{}
state = ~~ Q.state = &CState{}
state.n = ~~ Q.state.n = 3
state.n++ ~~ Q.state.n++
state.sides << ~~ Q.state.sides << 3
multi a, limits.size ~~ mut a := 0; a, Q.limits.size = 1, 2; println(a)
multi swap ~~ Q.sides[0], Q.sides[1] = Q.sides[1], Q.sides[0]
multi return ~~ mut a := 0; Q.limits.size, a = two(); println(a)
sides[..1][0] = ~~ Q.sides[..1][0] = 3
unsafe limits.size = ~~ unsafe { Q.limits.size = 3 }
unsafe sides[0] = ~~ unsafe { Q.sides[0] = 3 }
unsafe state.n = ~~ unsafe { Q.state.n = 3 }
unsafe grow() ~~ unsafe { Q.limits.grow() }
unsafe (*(&limits)).size ~~ unsafe { (*(&Q.limits)).size = 4 }
mut s := unsafe state ~~ mut s := unsafe { Q.state }; s.n = 3; println(Q.state.n)
mut s := state ~~ mut s := Q.state; s.n = 3; println(Q.state.n)
mut l := limits ~~ mut l := Q.limits; l.size = 3; println(Q.limits.size)
mut l := unsafe &limits ~~ mut l := unsafe { &Q.limits }; l.size = 3; println(Q.limits.size)
mut l := &limits ~~ mut l := &Q.limits; l.size = 3; println(Q.limits.size)
l := &limits ~~ l := &Q.limits; println(l.size)
arr << &limits ~~ mut a := []&CLimits{}; a << &Q.limits; println(a.len)
state.bump() ~~ Q.state.bump(); println(Q.state.n)
limits.grow() ~~ Q.limits.grow()
limits.grow2(1) ~~ Q.limits.grow2(1)
limits.get() ~~ println(Q.limits.get())
items[0].grow() ~~ Q.items[0].grow()
grow_fn(mut limits) ~~ grow_fn(mut Q.limits)
grow_fn(limits) ~~ grow_fn(Q.limits)
grow_fn(&limits) ~~ grow_fn(&Q.limits)
grow_fn(mut &limits) ~~ grow_fn(mut &Q.limits)
grow_ref(mut &limits) ~~ grow_ref(mut &Q.limits)
grow_ref(&limits) ~~ grow_ref(&Q.limits)
grow_fn(mut items[0]) ~~ grow_fn(mut Q.items[0])
read_ref(&limits) ~~ println(read_ref(&Q.limits))
read_ref(limits) ~~ println(read_ref(Q.limits))
read_val(limits) ~~ println(read_val(Q.limits))
bump_fn(mut state) ~~ bump_fn(mut Q.state); println(Q.state.n)
unsafe bump_fn(mut state) ~~ unsafe { bump_fn(mut Q.state) }; println(Q.state.n)
unsafe grow_fn(mut limits) ~~ unsafe { grow_fn(mut Q.limits) }; println(Q.limits.size)
inner_fn(mut limits.inner) ~~ inner_fn(mut Q.limits.inner)
push_fn(mut sides) ~~ push_fn(mut Q.sides)
push_fn(mut limits.sides) ~~ push_fn(mut Q.limits.sides)
set_fn(mut names) ~~ set_fn(mut Q.names)
inc_fn(mut size) ~~ inc_fn(mut Q.size)
inc_fn(mut limits.size) ~~ inc_fn(mut Q.limits.size)
gen_fn(mut limits) ~~ gen_fn(mut Q.limits)
names.delete ~~ Q.names.delete('a')
names.clear ~~ Q.names.clear()
names.reserve ~~ Q.names.reserve(5)
names.move ~~ println(Q.names.move())
limits.names.delete ~~ Q.limits.names.delete('a')
sides.clear ~~ Q.sides.clear()
sides.delete ~~ Q.sides.delete(0)
sides.insert ~~ Q.sides.insert(0, 3)
sides.prepend ~~ Q.sides.prepend(3)
sides.pop ~~ println(Q.sides.pop())
sides.sort ~~ Q.sides.sort()
sides.sort(a>b) ~~ Q.sides.sort(a > b)
sides.trim ~~ Q.sides.trim(1)
sides.drop ~~ Q.sides.drop(1)
sides.delete_last ~~ Q.sides.delete_last()
sides.reverse_in_place ~~ Q.sides.reverse_in_place()
limits.sides.clear ~~ Q.limits.sides.clear()
sides.clone/map/len ~~ println(Q.sides.clone().map(it + 1).len)
copy of flags.set ~~ mut f := Q.flags; f.set(.b); println(f)
const flags.set ~~ Q.flags.set(.b)
for mut x in sides ~~ for mut x in Q.sides { x++ }; println(Q.sides)
for mut x in limits.sides ~~ for mut x in Q.limits.sides { x++ }; println(Q.limits.sides)
for x in sides ~~ for x in Q.sides { println(x) }
mut a := sides.clone() ~~ mut a := Q.sides.clone(); a << 1; println(a)
mut a := sides ~~ mut a := Q.sides; a << 1; println(a)
mut a := sides[..1] ~~ mut a := Q.sides[..1]; a[0] = 8; println(Q.sides)
queue <- 1 ~~ Q.queue <- 1; println(<-Q.queue)
closure ~~ f := fn () { Q.limits.size = 3 }; f()
defer ~~ defer { Q.limits.size = 3 }
or block ~~ x := map[string]int{}; y := x['a'] or { Q.limits.size = 3; 1 }; println(y)
struct init field ~~ x := CLimits{ sides: Q.sides }; println(x.sides.len)'''
def write(d, files, form):
    os.makedirs('m/' + d); open('m/%s/form' % d, 'w').write(form); open('m/%s/v.mod' % d, 'w').write("Module { name: 'repro' }\n")
    for n, t in files.items():
        p = 'm/%s/%s' % (d, n); os.makedirs(os.path.dirname(p), exist_ok=True); open(p, 'w').write(t)
for i, line in enumerate(F.split('\n')):
    name, code = line.split(' ~~ ')
    for w in ('own', 'other'):
        q = '' if w == 'own' else 'config.'
        c = code.replace('Q.', q).replace('CLimits', q + 'Limits').replace('CState', q + 'State')
        fns = FNS.replace('LIM', q + 'Limits').replace('STA', q + 'State').replace('INN', q + 'Inner')
        used = ''.join(f + '\n\n' for f in fns.split('\n\n') if f[3:].split('(')[0].split('[')[0] + '(' in c)
        main = '\n%sfn main() {\n\t%s\n\tprintln(\'end\')\n}\n' % (used, c)
        d = 'c%03d_%s' % (i, w)
        if w == 'own': write(d, {'main.v': 'module main\n' + CFG + main}, name)
        else: write(d, {'main.v': 'import config\n' + main, 'config/config.v': 'module config\n' + CFG}, name)
BOX = 'struct Box {\nmut:\n\tsize int\n\tsides []int\n\tlimits config.Limits\n}\n\n'
WR = 'config.size = 3\n\tconfig.sides << 3\n\tconfig.limits.size = 3\n\tconfig.limits.sides << 3\n\tprintln(config.size + config.sides.len + config.limits.size)\n'
L = {
'mut local hides import': BOX + 'fn main() {\n\tprintln(config.size)\n\tif true {\n\tmut config := Box{}\n\t' + WR + '}\n}\n',
'mut param hides import': BOX + 'fn f(mut config Box) {\n\t' + WR + '}\n\nfn main() {\n\tmut b := Box{}\n\tf(mut b)\n}\n',
'mut receiver hides import': BOX + 'fn (mut config Box) f() {\n\t' + WR + '}\n\nfn main() {\n\tmut b := Box{}\n\tb.f()\n}\n',
'immut param hides import': BOX + 'fn f(config Box) {\n\t' + WR + '}\n\nfn main() {\n\tf(Box{})\n}\n',
'for mut hides import': BOX + 'fn main() {\n\tmut bs := [Box{}, Box{}]\n\tfor mut config in bs {\n\t' + WR + '\t}\n}\n',
'if guard hides import': BOX + 'fn opt() ?Box {\n\treturn Box{}\n}\n\nfn main() {\n\tif mut config := opt() {\n\t' + WR + '\t}\n}\n',
'closure capture hides import': BOX + 'fn main() {\n\tmut config := Box{}\n\tf := fn [mut config] () {\n\t' + WR + '\t}\n\tf()\n}\n',
'shared hides import': BOX + 'fn main() {\n\tshared config := Box{}\n\tlock config {\n\t' + WR + '\t}\n}\n',
'global of other module': 'fn main() {\n\tconfig.counter = 3\n\tconfig.counter++\n\tconfig.glimits.size = 3\n\tconfig.gsides << 4\n\tconfig.gsides[0] = 4\n\tprintln(config.counter + config.glimits.size + config.gsides.len)\n}\n',
'C symbol': 'fn main() {\n\tC.errno = 3\n\tprintln(C.errno + config.size)\n}\n',
'alias import': 'fn main() {\n\tcfg.limits.size = 3\n\tcfg.limits.grow()\n}\n',
'nested module': 'fn main() {\n\tdeep.limits.size = 3\n\tdeep.sides << 3\n}\n',
'own module qualified': 'fn main() {\n\tconfig.own()\n}\n',
'main qualified': 'struct L {\nmut:\n\tsize int\n}\n\nconst limits = L{}\n\nfn main() {\n\tmain.limits.size = 3\n\tprintln(limits.size)\n}\n',
'generic body': 'fn f[T](x T) {\n\tconfig.limits.size = 3\n\tprintln(x)\n}\n\nfn main() {\n\tf(1)\n}\n',
'method body and unused fn': 'struct A {}\n\nfn (a A) f() {\n\tconfig.sides[0] = 3\n}\n\nfn unused() {\n\tconfig.sides << 3\n}\n\nfn main() {\n\tA{}.f()\n}\n',
'const of math': 'fn main() {\n\tmath.pi = 3.0\n\tprintln(math.pi)\n}\n',
'const config in another file': 'fn main() {\n\tconfig.limits.size = 3\n\tconfig.counter = 4\n}\n',
'result of a call and pointer from fn': 'fn main() {\n\tconfig.get_state().n = 3\n\tmut p := config.get_state()\n\tp.n = 4\n\tprintln(p.n)\n}\n',
'method value and const in lock': 'struct S {\nmut:\n\tn int\n}\n\nfn main() {\n\tshared s := S{}\n\tlock s {\n\t\ts.n = config.limits.size\n\t\tconfig.limits.size = s.n\n\t}\n}\n',
'two files, import only in one': 'fn main() {\n\tconfig.limits.sides << 4\n}\n',
'in $if and test of expression mut': 'fn main() {\n\t$if linux {\n\t\tconfig.limits.size = 3\n\t}\n}\n',
}
G = '\npub __global counter = 1\n\npub __global glimits = Limits{}\n\npub __global gsides = [1]\n'
for i, (n, t) in enumerate(L.items()):
    imp = {'alias import': 'import config as cfg\n\n', 'nested module': 'import a.deep\n\n', 'main qualified': '', 'const of math': 'import math\n\n'}.get(n, 'import config\n\n')
    fs = {'main.v': imp + t, 'config/config.v': 'module config\n' + CFG}
    if 'global' in n or 'const config' in n: fs['config/config.v'] = '@[has_globals]\nmodule config\n' + CFG + G
    if n == 'own module qualified': fs['config/config.v'] += '\npub fn own() {\n\tconfig.limits.size = 3\n\tprintln(limits.size)\n}\n'
    if 'from fn' in n: fs['config/config.v'] += '\npub fn get_state() &State {\n\treturn unsafe { state }\n}\n'
    if n == 'nested module': fs = {'main.v': imp + t, 'a/deep/deep.v': 'module deep\n' + CFG}
    if n in ('main qualified', 'const of math'): fs = {'main.v': imp + t}
    if n.startswith('const config'): fs['other.v'] = 'module main\n\nstruct Info {\n\tsize int = 5\n}\n\nconst config = Info{}\n'
    write('z%03d' % i, fs, n)
PYEOF
# Runs every program of m/ with both compilers, 5 at once, and prints one line per program and compiler.
root=$PWD; export root
one() { p=$1; w=$2; V=$BASEV; [ $w = new ] && V=$NEWV
  d=$root/mw/$w/$p.$BASHPID; mkdir -p "$d/tmp"; f=$(cat "$root/m/$p/flags" 2>/dev/null); cp -r "$root/m/$p" "$d/src"; cd "$d/src"
  VTMP=$d/tmp VCACHE=$root/warm_$w VCOLORS=never timeout -k 5 60 "$V" $f run . > "$d/out" 2> "$d/err" < /dev/null; rc=$?
  grep -aE '(error|panic|notice|warning):' "$d/err" | sed -E 's/^([^ ]*\/)?([a-z_]+\.v:)/\2/' | cut -c1-170 | head -4 > "$d/e"
  echo "rc=$rc out=$(tr '\n' '|' < "$d/out" | cut -c1-90) $(tr '\n' '#' < "$d/e")" > "$root/mw/$w.$p.txt"; }
export -f one; mkdir -p mw warm_base warm_new
p0=$(ls m | grep -v _other | head -1); for w in base new; do one "$p0" $w & done; wait; echo "caches warm after $SECONDS s"
for p in $(ls m); do echo "$p base"; echo "$p new"; done | xargs -P 5 -L 1 bash -c 'one $0 $1'
for p in $(ls m); do b=$(cat "mw/base.$p.txt"); n=$(cat "mw/new.$p.txt"); echo "$p :: $(cat "m/$p/form")"; if [ "$b" = "$n" ]; then echo "    both $b"; else echo "    BASE $b"; echo "    NEW  $n"; fi; done > "$RESULT/matrix.txt"
cat "$RESULT/matrix.txt"; echo "took $SECONDS s"
