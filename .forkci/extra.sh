python3 -I - <<'PYEOF'
import os
PRE = '''import os
import config

struct Inner {
	n int
}

struct S {
	a     int
	b     string
	inner Inner
}

enum Color {
	red
	green
}

type Sum = int | string

const cnames = ['a', 'b']
const cstr = 'a b'
const cmap = {
	'a': 1
}
const cnum = 5
const cs = S{}

__global gnames = ['a', 'b']
__global gs = S{}

fn get_names() []string {
	return ['a', 'b']
}

fn get_s() S {
	return S{}
}

fn (s S) list() []string {
	return ['a']
}

'''
SRC = '''['a', 'b']
[1, 2]
[1, 2]!
[]string{}
[]string{len: 2}
[]string{}.fields
{'a': 1}
map[string]int{}
0 .. 3
'abc'
'a ${names.len}'
`5`
1.5
12
true
-1
!true
(['a', 'b'])
(names)
(S).fields
(s).fields
names
names[0]
names[..1]
names[0].fields
names.map(it)
names.map(it).fields
names + names
cnames
cnames[0]
cnames.fields
cstr
cstr.split(' ')
cmap
cnum
cs
cs.fields
cs.inner.fields
gnames
gs.fields
config.names.fields
config.limits.fields
config.Limits.fields
undefined_name
undefined_name.fields
undefined_name.inner.fields
Undefined.fields
get_names
get_names.fields
get_names.params
get_names()
get_names().fields
get_s().fields
get_s().inner.fields
get_s().inner.values
ss[0].fields
ss[0].inner.fields
ss[i].fields
ss[i].inner.fields
S{}.fields
s
S
Sum
Sum.variants
Color
Color.values
s.inner.fields
s.a.fields
s.missing.fields
s.list.params
int
int.fields
[]int
typeof(s).fields
&s.fields
nil
none
.red
Color.red.fields
1 + 2
'a b'.fields
'a b'.fields()
opt
opt or { S{} }
opt?.fields
if true { names } else { names }
fn () {}
os.args
os.args.fields
os.args.split(' ')
os.File.fields
$env('HOME')
s.list()
sizeof(int)
int(5)
[]string(names)
s.$(names)
unsafe { names }'''
def write(d, files, form, flags='-enable-globals'):
    os.makedirs('m/' + d); open('m/%s/form' % d, 'w').write(form); open('m/%s/flags' % d, 'w').write(flags); open('m/%s/v.mod' % d, 'w').write("Module { name: 'repro' }\n")
    for n, t in files.items():
        p = 'm/%s/%s' % (d, n); os.makedirs(os.path.dirname(p), exist_ok=True); open(p, 'w').write(t)
CFG = "module config\n\npub const names = ['a', 'b']\npub const limits = Limits{}\n\npub struct Limits {\npub:\n\tsize int\n}\n"
LOC = "\tnames := ['a', 'b']\n\ts := S{}\n\tss := [S{}]\n\ti := 0\n\topt := ?S(S{})\n\t_ = names.len + s.a + ss.len + i + os.args.len + config.names.len\n\t_ = opt\n"
def full(src, var='x'): return PRE + 'fn main() {\n' + LOC + "\t$for %s in %s {\n\t\tprintln('it ' + %s.str())\n\t}\n\tprintln('end')\n}\n" % (var, src, var)
for i, s in enumerate(SRC.split('\n')):
    t = full(s)
    if s.endswith(('.fields', '.params', '.values')) or s in ('s', 'S', 'cs', 'Color', 'names'): t = t.replace('x.str()', 'x.name')
    write('s%03d' % i, {'main.v': t, 'config/config.v': CFG}, s)
D = "$for x in ['a', 'b'] {\n\t\tprintln('it ' + x.str())\n\t}\n"
C = {
'used generic fn': 'fn f[T](v T) {\n\t' + D + '}\n\nfn main() {\n\tf(1)\n}\n',
'unused generic fn': 'fn f[T](v T) {\n\t' + D + '}\n\nfn main() {\n}\n',
'unused fn': 'fn f() {\n\t' + D + '}\n\nfn main() {\n}\n',
'in $for of a struct': 'struct S {\n\ta int\n}\n\nfn main() {\n\t$for f in S.fields {\n\tprintln(f.name)\n\t' + D + '}\n}\n',
'in $for of a generic': 'struct S {\n\ta int\n}\n\nfn g[T](v T) {\n\t$for f in T.fields {\n\tprintln(f.name)\n\t' + D + '}\n}\n\nfn main() {\n\tg(S{})\n}\n',
'in $for of methods': 'struct S {\n\ta int\n}\n\nfn (s S) m() {}\n\nfn main() {\n\t$for f in S.methods {\n\tprintln(f.name)\n\t' + D + '}\n}\n',
'in $for of values': 'enum E {\n\ta\n}\n\nfn main() {\n\t$for f in E.values {\n\tprintln(f.name)\n\t' + D + '}\n}\n',
'in $for of an empty struct': 'struct S {}\n\nfn main() {\n\t$for f in S.fields {\n\tprintln(f.name)\n\t' + D + '}\n}\n',
'in $for of strings': "fn main() {\n\t$for f in 'a b'.split(' ') {\n\tprintln(f)\n\t" + D + '}\n}\n',
'in $if true': 'fn main() {\n\t$if linux {\n\t' + D + '}\n}\n',
'in $if false': 'fn main() {\n\t$if windows {\n\t' + D + '}\n}\n',
'in generic $if': 'fn f[T](v T) {\n\t$if T is int {\n\t' + D + '}\n}\n\nfn main() {\n\tf(1)\n}\n',
'closure': 'fn main() {\n\tf := fn () {\n\t' + D + '}\n\tf()\n}\n',
'method': 'struct S {}\n\nfn (s S) m() {\n\t' + D + '}\n\nfn main() {\n\tS{}.m()\n}\n',
'for, if, match, defer': 'fn main() {\n\tfor _ in 0 .. 1 {\n\t' + D + '\t}\n\tif true {\n\t' + D + '\t}\n\tmatch 1 {\n\t1 {\n\t' + D + '\t}\n\telse {}\n\t}\n\tdefer {\n\t' + D + '\t}\n}\n',
'script without main': D,
'generic source of param': "struct S {\n\ta int\n}\n\nfn f[T](v []T) {\n\t$for x in v[0].fields {\n\t\tprintln(x.name)\n\t}\n}\n\nfn main() {\n\tf([S{}])\n}\n",
'T array elem': "struct S {\n\ta []int\n}\n\nfn f[T](v T) {\n\t$for x in T.fields {\n\t\t$for y in v.$(x.name) {\n\t\t\tprintln(y)\n\t\t}\n\t\t$for y in v.$(x.name).fields {\n\t\t\tprintln(y)\n\t\t}\n\t}\n}\n\nfn main() {\n\tf(S{})\n}\n",
'control: field.attrs loop var': "struct S {\n\ta int @[x: 1; y]\n\tn N\n}\n\nstruct N {\n\tz int\n}\n\nfn main() {\n\ts := S{}\n\t$for f in S.fields {\n\t\t$for a in f.attributes {\n\t\t\tprintln(a.name)\n\t\t}\n\t\t$if f.typ is $struct {\n\t\t\t$for g in f.typ.fields {\n\t\t\t\tprintln(g.name)\n\t\t\t}\n\t\t}\n\t}\n\t$for f in s.n.fields {\n\t\tprintln(f.name)\n\t}\n}\n",
'multi-line array literal': "fn main() {\n\t$for x in [\n\t\t'a',\n\t\t'b',\n\t] {\n\t\tprintln(x)\n\t}\n}\n",
'array of structs': "struct P {\n\tn int\n}\n\nfn main() {\n\t$for x in [P{1}, P{2}] {\n\t\tprintln(x)\n\t}\n}\n",
}
R = {
'unused generic fn, runtime split': 'import os\n\nfn f[T](v T) {\n\t$for x in os.args[0].split(\'/\') {\n\t\tprintln(x)\n\t}\n}\n\nfn main() {\n}\n',
'used generic fn, runtime split': 'import os\n\nfn f[T](v T) {\n\t$for x in os.args[0].split(\'/\') {\n\t\tprintln(x)\n\t}\n}\n\nfn main() {\n\tf(1)\n}\n',
'control: loops over locals and params with nested loops': "struct S {\n\ta int\n\tn N\n}\n\nstruct N {\n\tz int\n}\n\nfn f[T](param T) {\n\t$for f in param.fields {\n\t\tprintln(f.name)\n\t\tlocal := param.$(f.name)\n\t\t$for g in local.fields {\n\t\t\tprintln(g.name)\n\t\t}\n\t\t$if f.typ is $struct {\n\t\t\t$for g in f.typ.fields {\n\t\t\t\tprintln(g.name)\n\t\t\t}\n\t\t}\n\t}\n}\n\nfn main() {\n\ts := S{}\n\t$for f in s.n.fields {\n\t\tprintln(f.name)\n\t}\n\tf(s)\n}\n",
'control: param with the name of a constant': "struct S {\n\ta int\n}\n\nconst names = 'x y'\n\nfn f(names S) {\n\t$for g in names.fields {\n\t\tprintln(g.name)\n\t}\n}\n\nfn main() {\n\tf(S{})\n\t$for n in names.split(' ') {\n\t\tprintln(n)\n\t}\n}\n",
'constant in a module, own and imported': None,
}
for i, (n, t) in enumerate(R.items()):
    if t: write('r%03d' % i, {'main.v': t}, n)
write('r010', {'main.v': 'import lib\n\nfn main() {\n\tlib.f()\n}\n', 'lib/lib.v': "module lib\n\npub const names = ['a']\n\npub fn f() {\n\t$for n in names {\n\t\tprintln(n)\n\t}\n}\n"}, 'constant in its module')
for i, (n, t) in enumerate(C.items()): write('t%03d' % i, {'main.v': t}, n)
write('t090', {'main.v': 'import lib\n\nfn main() {\n\tlib.f()\n}\n', 'lib/lib.v': 'module lib\n\npub fn f() {\n\t' + D + '}\n'}, 'in an imported module')
write('t091', {'main.v': 'import lib\n\nfn main() {\n\tlib.g(1)\n}\n', 'lib/lib.v': 'module lib\n\npub fn g[T](v T) {\n\t' + D + '}\n'}, 'in a generic of an imported module')
write('t092', {'main.v': 'import lib\n\nfn main() {\n\tprintln(lib.ok)\n}\n', 'lib/lib.v': 'module lib\n\npub const ok = 1\n\npub fn g[T](v T) {\n\t' + D + '}\n\npub fn f() {\n\t' + D + '}\n'}, 'unused functions of an imported module')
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
echo "=== fmt of an unsupported source"; printf "fn main() {\n\t\$for x in ['a', 'b'] {\n\t\tprintln(x)\n\t}\n\t\$for x in ''.fields {\n\t\tprintln(x)\n\t}\n}\n" > f.v; for w in base new; do echo "-- $w"; $w/v fmt f.v; done
echo "=== fixture"; cd new; ./v vlib/v/checker/tests/comptime_for_source_without_name_err.vv > $RESULT/fixture.out 2>&1; cat $RESULT/fixture.out; cd ../base; cp ../new/vlib/v/checker/tests/comptime_for_source_without_name_err.vv .; ./v comptime_for_source_without_name_err.vv; echo "base rc=$?"
