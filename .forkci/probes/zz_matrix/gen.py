# gen.py <out dir>: one folder per cell <construct>__<main type>__<lib kind> with two programs: c/ (the main type
# is named like the one of lib) and u/ (the same program with the main type named Zan).
import sys, os, re
OUT = sys.argv[1]

# main types: declarations, type text, value
T = {
 'st': ('struct NAME {\n\tn int\n}', 'NAME', 'NAME{ n: 7 }'),
 'sc': ("struct NAME {\n\tn int\n}\n\nfn (b NAME) check() string {\n\treturn 'maincheck${b.n}'\n}", 'NAME', 'NAME{ n: 7 }'),
 'sr': ('struct NAME {\n\treason string\n}', 'NAME', "NAME{ reason: 'mine' }"),
 'ar': ('struct NAME {\n\tn int\n}', '[]NAME', '[NAME{ n: 7 }]'),
 'aa': ('struct NAME {\n\tn int\n}', '[][]NAME', '[[NAME{ n: 7 }]]'),
 'mp': ('struct NAME {\n\tn int\n}', 'map[string]NAME', "{\n\t\t'a': NAME{ n: 7 }\n\t}"),
 'op': ('struct NAME {\n\tn int\n}', '?NAME', '?NAME(NAME{ n: 7 })'),
 'pt': ('struct NAME {\n\tn int\n}', '&NAME', '&NAME{ n: 7 }'),
 'fx': ('struct NAME {\n\tn int\n}', '[2]NAME', '[NAME{ n: 7 }, NAME{}]!'),
 'ch': ('struct NAME {\n\tn int\n}', 'chan NAME', 'chan NAME{cap: 1}'),
 'fu': ('struct NAME {\n\tn int\n}\n\nfn idf(b NAME) NAME {\n\treturn b\n}', 'fn (NAME) NAME', 'idf'),
 'en': ('enum NAME {\n\ta\n\tb\n}', 'NAME', 'NAME.b'),
 'ai': ('type NAME = int', 'NAME', 'NAME(7)'),
 'as': ('struct Under {\n\tn int\n}\n\ntype NAME = Under', 'NAME', 'NAME(Under{ n: 7 })'),
 'al': ('type NAME = []int', 'NAME', 'NAME([7])'),
 'su': ('struct M1 {\n\tn int\n}\n\ntype NAME = M1 | int', 'NAME', 'NAME(M1{ n: 7 })'),
 'if': ("interface NAME {\n\tspeak() string\n}\n\nstruct Dog {\n\tn int\n}\n\nfn (d Dog) speak() string {\n\treturn 'w'\n}", 'NAME', 'NAME(Dog{ n: 7 })'),
 'ge': ('struct NAME[T] {\n\tn T\n}', 'NAME[int]', 'NAME[int]{ n: 7 }'),
 'ba': ('struct NAME {\n\tn int\n}\n\ntype Banned = NAME', 'Banned', 'Banned(NAME{ n: 7 })'),
 'lb': ('struct NAME {\n\tn int\n}', 'lib.Box[NAME]', 'lib.Box[NAME]{ item: NAME{ n: 7 } }'),
 'mb': ('struct NAME {\n\tn int\n}\n\nstruct Crate[T] {\n\tc T\n}', 'Crate[NAME]', 'Crate[NAME]{ c: NAME{ n: 7 } }'),
 'em': ('struct NAME {\n\tn int\n}\n\nstruct Outer {\n\tNAME\n}', 'Outer', 'Outer{ NAME: NAME{ n: 7 } }'),
}
NOPRINT = ['ch', 'fu', 'ai', 'as', 'al', 'ba', 'su', 'if']

# kinds of lib's own Ban: declaration, how lib names it
LK = {
 'st': ("pub struct Ban {\npub mut:\n\treason string = 'lib'\n}\n\npub fn (b Ban) check() string {\n\treturn 'libcheck'\n}", 'Ban', ''),
 'en': ('pub enum Ban {\n\tx\n\ty\n}', 'Ban', ''),
 'ai': ('pub type Ban = int', 'Ban', ''),
 'as': ("pub struct Low {\npub:\n\treason string\n}\n\npub fn (b Low) check() string {\n\treturn 'libcheck'\n}\n\npub type Ban = Low", 'Ban', ''),
 'su': ('pub type Ban = int | string', 'Ban', ''),
 'if': ('pub interface Ban {\n\tcheck() string\n}', 'Ban', ''),
 'ge': ("pub struct Ban[T] {\npub:\n\treason T\n}\n\npub fn (b Ban[T]) check() string {\n\treturn 'libcheck'\n}", 'Ban[int]', ''),
 'se': ('pub fn own() Ban {\n\treturn Ban{}\n}', 'Ban', 'import other { Ban }\n'),
 'ot': ('pub fn own() other.Ban {\n\treturn other.Ban{}\n}', 'other.Ban', 'import other\n'),
}
OTHER = "module other\n\npub struct Ban {\npub mut:\n\treason string = 'other'\n}\n\npub fn (b Ban) check() string {\n\treturn 'othercheck'\n}\n\npub struct Bound[T] {\npub:\n\tproto T\n}\n\npub fn (b Bound[T]) invoke() string {\n\treturn 'other invoked'\n}\n\npub type BoundInt = Bound[int]\n"
HEAD = '''pub interface Invoker {
	invoke() string
}

pub struct Bound[T] {
pub:
	proto T
}

pub fn (b Bound[T]) invoke() string {
	return 'invoked'
}

pub struct Pair[A, B] {
pub:
	a A
	b B
}

pub fn (b Pair[A, B]) invoke() string {
	return 'pair'
}

pub interface Any {}

pub interface Guard {
	check() string
}

pub interface Reasoned {
	reason string
}

pub interface HasItem {
	item LBAN
}

pub struct Box[T] {
pub:
	item T
}

pub fn desc[T](v T) string {
	return 'DESC'
}

pub fn keep[T](v T) T {
	return v
}
'''
R = 'pub fn run[T](v T, conv fn (T) T) string {\n%s\n}\n'
I = '\ti := Invoker(Bound[T]{\n\t\tproto: v\n\t})\n'
C = {
 'is': R % (I + "\treturn '${i is Bound[T]} ${i !is Bound[T]} ${i.invoke()}'"),
 'match': R % (I + "\treturn match i {\n\t\tBound[T] { 'm ' + desc(i.proto) }\n\t\telse { 'none' }\n\t}"),
 'match2': R % (I + "\treturn match i {\n\t\tBound[int], Bound[T] { 'm' }\n\t\telse { 'none' }\n\t}"),
 'matchl': R % (I + "\treturn match i {\n\t\tBound[LBAN] { 'lib' }\n\t\tBound[T] { 'm' }\n\t\telse { 'none' }\n\t}"),
 'as': R % (I + "\tb := i as Bound[T]\n\treturn desc(b.proto)"),
 'smart': R % (I + "\tif i is Bound[T] {\n\t\treturn desc(i.proto) + i.invoke()\n\t}\n\treturn 'none'"),
 'smartneg': R % (I + "\tif i !is Bound[T] {\n\t\treturn 'none'\n\t}\n\treturn desc(i.proto)"),
 'smartand': R % (I + "\tok := i is Bound[T] && desc(i.proto).len > 0\n\treturn ok.str()"),
 'lit': R % (I + "\treturn '${i is Bound[LBAN]} ${i is Bound[T]} ${i is Bound[int]}'"),
 'anyis': R % "\ta := Any(v)\n\treturn '${a is T} ${a is LBAN}'",
 'anymatch': R % "\ta := Any(v)\n\treturn match a {\n\t\tT { 'm' }\n\t\telse { 'none' }\n\t}",
 'anyas': R % "\ta := Any(v)\n\tx := a as T\n\treturn desc(x)",
 'anyarr': R % "\ta := Any([v])\n\tm := match a {\n\t\t[]T { 'm' }\n\t\telse { 'none' }\n\t}\n\treturn '${a is []T} ${m}'",
 'anymap': R % "\ta := Any({\n\t\t'k': v\n\t})\n\treturn '${a is map[string]T}'",
 'anyptr': R % "\ta := Any(&v)\n\treturn '${a is T}'",
 'nested': R % "\ti := Invoker(Bound[Bound[T]]{\n\t\tproto: Bound[T]{\n\t\t\tproto: v\n\t\t}\n\t})\n\tm := match i {\n\t\tBound[Bound[T]] { 'm' }\n\t\telse { 'none' }\n\t}\n\treturn '${i is Bound[Bound[T]]} ${i is Bound[T]} ${m}'",
 'narr': R % "\ti := Invoker(Bound[[]T]{\n\t\tproto: [v]\n\t})\n\tm := match i {\n\t\tBound[[]T] { 'm' }\n\t\telse { 'none' }\n\t}\n\treturn '${i is Bound[[]T]} ${i is Bound[T]} ${m}'",
 'nmap': R % "\ti := Invoker(Bound[map[string]T]{\n\t\tproto: {\n\t\t\t'a': v\n\t\t}\n\t})\n\tm := match i {\n\t\tBound[map[string]T] { 'm' }\n\t\telse { 'none' }\n\t}\n\treturn '${i is Bound[map[string]T]} ${m}'",
 'nopt': R % "\ti := Invoker(Bound[?T]{\n\t\tproto: v\n\t})\n\treturn '${i is Bound[?T]} ${i is Bound[T]}'",
 'nptr': R % "\ti := Invoker(Bound[&T]{\n\t\tproto: &v\n\t})\n\treturn '${i is Bound[&T]} ${i is Bound[T]}'",
 'nfn': R % "\ti := Invoker(Bound[fn (T) T]{\n\t\tproto: conv\n\t})\n\treturn '${i is Bound[fn (T) T]} ${i is Bound[T]}'",
 'pair': R % "\ti := Invoker(Pair[T, LBAN]{\n\t\ta: v\n\t})\n\tj := Invoker(Pair[LBAN, T]{\n\t\tb: v\n\t})\n\tk := Invoker(Pair[T, T]{\n\t\ta: v\n\t\tb: v\n\t})\n\tm := match i {\n\t\tPair[LBAN, T] { 'lt' }\n\t\tPair[T, T] { 'tt' }\n\t\tPair[T, LBAN] { 'tl' }\n\t\telse { 'none' }\n\t}\n\treturn '${i is Pair[T, LBAN]} ${i is Pair[LBAN, T]} ${i is Pair[T, T]} ${j is Pair[T, LBAN]} ${j is Pair[LBAN, T]} ${j is Pair[T, T]} ${k is Pair[T, LBAN]} ${k is Pair[LBAN, T]} ${k is Pair[T, T]} ${m}'",
 'sel': '//import other\n' + R % "\ti := Invoker(other.Bound[T]{\n\t\tproto: v\n\t})\n\treturn '${i is other.Bound[T]} ${i is Bound[T]} ${i.invoke()}'",
 'selm': '//import other\n' + R % "\ti := Invoker(other.Bound[T]{\n\t\tproto: v\n\t})\n\treturn match i {\n\t\tBound[T] { 'lib' }\n\t\tother.Bound[T] { 'm ' + desc(i.proto) }\n\t\telse { 'none' }\n\t}",
 'sela': '//import other\n' + R % "\ti := Invoker(other.Bound[T]{\n\t\tproto: v\n\t})\n\tb := i as other.Bound[T]\n\treturn desc(b.proto)",
 'isclo': R % (I + "\tf := fn [i] [T]() bool {\n\t\treturn i is Bound[T]\n\t}\n\treturn f().str()"),
 'isfilter': R % ("\titems := [Invoker(Bound[T]{\n\t\tproto: v\n\t}), Invoker(Bound[int]{})]\n\treturn '${items.filter(it is Bound[T]).len} ${items.any(it is Bound[T])}'"),
 'isfor': R % ("\titems := [Invoker(Bound[T]{\n\t\tproto: v\n\t}), Invoker(Bound[int]{})]\n\tmut n := 0\n\tfor it in items {\n\t\tif it is Bound[T] {\n\t\t\tn++\n\t\t\t_ = keep(it.proto)\n\t\t}\n\t}\n\treturn n.str()"),
 'recv': "pub struct Reg[T] {\npub mut:\n\titems []Invoker\n}\n\nfn (mut r Reg[T]) put(v T) {\n\tr.items << Bound[T]{\n\t\tproto: v\n\t}\n}\n\nfn (r Reg[T]) first() ?T {\n\tfor it in r.items {\n\t\tif it is Bound[T] {\n\t\t\treturn it.proto\n\t\t}\n\t}\n\treturn none\n}\n\nfn (r Reg[T]) count() string {\n\treturn match r.items[0] {\n\t\tBound[T] { 'm' }\n\t\telse { 'none' }\n\t}\n}\n\n" + R % "\tmut r := Reg[T]{}\n\tr.put(v)\n\tx := r.first() or { return 'missing' }\n\treturn desc(x) + r.count()",
 'clofn': R % "\tf := fn [v, conv] [T]() T {\n\t\treturn conv(v)\n\t}\n\treturn desc(f())",
 'cloarg': "fn drain[T](values []T, each fn (T)) {\n\tfor x in values {\n\t\teach(x)\n\t}\n}\n\n" + R % "\tmut out := []string{}\n\tmut o := &out\n\tdrain([v], fn [conv, mut o] [T](x T) {\n\t\to << desc(conv(x))\n\t})\n\treturn out.join(',')",
 'cloval': R % "\tf := fn [v] [T]() T {\n\t\treturn v\n\t}\n\treturn desc(f())",
 'clobox': R % "\tb := Bound[T]{\n\t\tproto: v\n\t}\n\tl := [v]\n\tf := fn [b, l] [T]() string {\n\t\treturn desc(b.proto) + desc(l[0]) + b.invoke()\n\t}\n\treturn f()",
 'clofns': R % "\tfs := [conv, conv]\n\tm := {\n\t\t'a': conv\n\t}\n\tf := fn [fs, m, v] [T]() string {\n\t\tg := m['a'] or { return 'none' }\n\t\treturn desc(fs[0](v)) + desc(g(v))\n\t}\n\treturn f()",
 'cloopt': R % "\tmut c := ?fn (T) T(none)\n\tc = conv\n\tf := fn [c, v] [T]() string {\n\t\tg := c or { return 'none' }\n\t\treturn desc(g(v))\n\t}\n\treturn f()",
 'clonest': R % "\tf := fn [v, conv] [T]() string {\n\t\tg := fn [v, conv] [T]() T {\n\t\t\treturn conv(v)\n\t\t}\n\t\treturn desc(g())\n\t}\n\treturn f()",
 'cloalias': "pub type Conv[T] = fn (T) T\n\n" + "pub fn run[T](v T, conv Conv[T]) string {\n\tf := fn [v, conv] [T]() T {\n\t\treturn conv(v)\n\t}\n\treturn desc(f())\n}\n",
 'clohook': "pub struct Hook[T] {\npub:\n\tcb fn (T) T = unsafe { nil }\n}\n\nfn (h Hook[T]) fire(v T) T {\n\tf := fn [h, v] [T]() T {\n\t\treturn h.cb(v)\n\t}\n\treturn f()\n}\n\n" + R % "\th := Hook[T]{\n\t\tcb: conv\n\t}\n\tr := h.cb(v)\n\treturn desc(h.fire(r))",
 'closp': R % "\tch := chan string{cap: 1}\n\tt := spawn fn [v, conv, ch] [T]() {\n\t\tch <- desc(conv(v))\n\t}()\n\tt.wait()\n\treturn <-ch",
 'clomr': "fn two[T](v T, f fn (T) (T, int)) string {\n\tg := fn [f, v] [T]() (T, int) {\n\t\treturn f(v)\n\t}\n\ta, b := g()\n\treturn desc(a) + b.str()\n}\n\n" + R % "\treturn two(v, fn [conv] [T](x T) (T, int) {\n\t\treturn conv(x), 5\n\t})",
 'ctif': R % "\tmut o := ''\n\t$if T is Guard {\n\t\to += 'guard ' + v.check()\n\t}\n\t$if T is Reasoned {\n\t\to += 'reasoned ' + v.reason\n\t}\n\t$if T !is Guard {\n\t\to += 'noguard'\n\t}\n\treturn o",
 'ctnot': R % "\t$if !(T is Guard) {\n\t\treturn 'no'\n\t} $else {\n\t\treturn v.check()\n\t}",
 'ctval': R % "\tmut o := ''\n\t$if v is Guard {\n\t\to += 'guard ' + v.check()\n\t}\n\t$if v is LBAN {\n\t\to += 'lib'\n\t}\n\t$if v !is LBAN {\n\t\to += 'nolib'\n\t}\n\treturn o",
 'ctty': R % "\tmut o := ''\n\t$if T is LBAN {\n\t\to += 'a'\n\t}\n\t$if T is []LBAN {\n\t\to += 'b'\n\t}\n\t$if T is ?LBAN {\n\t\to += 'c'\n\t}\n\t$if T is map[string]LBAN {\n\t\to += 'd'\n\t}\n\t$if T is &LBAN {\n\t\to += 'e'\n\t}\n\t$if T is [2]LBAN {\n\t\to += 'f'\n\t}\n\t$if T is Box[LBAN] {\n\t\to += 'g'\n\t}\n\t$if T !is LBAN {\n\t\to += 'n'\n\t}\n\treturn o",
 'ctin': R % "\tmut o := ''\n\t$if T in [LBAN, int] {\n\t\to += 'in'\n\t}\n\t$if T !in [LBAN, string] {\n\t\to += 'notin'\n\t}\n\treturn o",
 'ctunal': R % "\tmut o := ''\n\t$if T.unaliased_typ is LBAN {\n\t\to += 'u'\n\t}\n\t$if T.unaliased_typ is Guard {\n\t\to += 'g'\n\t}\n\treturn o + 'x'",
 'cteq': R % "\tmut o := ''\n\t$if T.typ == LBAN.typ {\n\t\to += 'eq'\n\t}\n\t$if T.idx == LBAN.idx {\n\t\to += 'idx'\n\t}\n\treturn o + 'x'",
 'rteq': R % "\treturn '${T.idx == typeof[LBAN]().idx} ${typeof(v).idx == T.idx} ${typeof(v).idx == typeof[LBAN]().idx} ${typeof[T]().idx == T.idx}'",
 'ctand': R % "\t$if T is Guard && T !is LBAN {\n\t\treturn 'a' + v.check()\n\t} $else $if T is LBAN || T is Guard {\n\t\treturn 'b'\n\t}\n\treturn 'c'",
 'ctbox': R % "\tb := Box[T]{\n\t\titem: v\n\t}\n\treturn has(b) + has(b.item)" + "\nfn has[U](u U) string {\n\tmut o := ''\n\t$if U is HasItem {\n\t\to += 'has'\n\t}\n\t$if U is Box[LBAN] {\n\t\to += 'libbox'\n\t}\n\treturn o + '.'\n}\n",
 'ctcase': R % "\treturn $match T {\n\t\tLBAN { 'lib' }\n\t\t[]LBAN { 'libarr' }\n\t\tGuard { 'guard' }\n\t\t$else { 'none' }\n\t}",
 'names': R % "\ti := Invoker(Bound[T]{\n\t\tproto: v\n\t})\n\ta := Any(v)\n\treturn '${T.name}|${typeof(v).name}|${typeof[T]().name}|${typeof[Bound[T]]().name}|${i.type_name()}|${a.type_name()}|${desc(v)}'",
 'namesis': R % (I + "\tif i is Bound[T] {\n\t\treturn '${typeof(i).name}|${typeof(i.proto).name}|${T.name}|${i}'\n\t}\n\treturn 'none'"),
 'namesas': R % (I + "\tx := i as Bound[T]\n\treturn '${typeof(x).name}|${typeof(x.proto).name}|${x}'"),
 'badas': R % (I + "\tx := i as Bound[string]\n\treturn x.proto"),
 'badas2': R % ("\ti := Invoker(Bound[string]{})\n\tx := i as Bound[T]\n\treturn desc(x.proto)"),
 'mainkey': R % "\tmut m := map[string]int{}\n\tm[T.name] = 1\n\tm[typeof(v).name] = 2\n\tm[typeof[LBAN]().name] = 3\n\treturn m.str()",
 'giface': "pub interface Maker[T] {\n\tmake() T\n}\n\npub struct Impl[T] {\npub:\n\tx T\n}\n\nfn (i Impl[T]) make() T {\n\treturn i.x\n}\n\n" + R % "\tm := Maker[T](Impl[T]{\n\t\tx: v\n\t})\n\tk := match m {\n\t\tImpl[T] { 'm' }\n\t\telse { 'none' }\n\t}\n\treturn '${m is Impl[T]} ${k} ' + desc(m.make())",
 'getter': "pub interface Getter {\n\tget() LBAN\n}\n\npub interface Feeder {\n\tfeed(b LBAN) string\n}\n\npub struct Src[T] {\npub:\n\tx T\n}\n\nfn (s Src[T]) get() T {\n\treturn s.x\n}\n\nfn (s Src[T]) feed(b T) string {\n\treturn ''\n}\n\nfn chk[U](u U) string {\n\tmut o := ''\n\t$if U is Getter {\n\t\to += 'getter'\n\t}\n\t$if U is Feeder {\n\t\to += 'feeder'\n\t}\n\treturn o + '.'\n}\n\n" + R % "\treturn chk(Src[T]{\n\t\tx: v\n\t})",
 'constr': "fn need[G Guard](g G) string {\n\treturn g.check()\n}\n\n" + R % "\t$if T is Guard {\n\t\treturn need(v)\n\t}\n\treturn 'no'",
 'conv2if': R % "\t$if T is Guard {\n\t\tg := Guard(v)\n\t\treturn '${g.check()} ${g is T} ${g is LBAN}'\n\t}\n\treturn 'no'",
}
FIELDS = '''pub fn fields[T](p T) string {
	mut out := []string{}
	$for f in T.fields {
		mut s := f.name + ':' + typeof(p.$(f.name)).name
		$if f.typ is Guard {
			s += ' guard'
		}
		$if f.typ !is Guard {
			s += ' noguard'
		}
		$if f.typ is Reasoned {
			s += ' reasoned'
		}
		$if f.typ is LBAN {
			s += ' lib'
		}
		$if f.typ !is LBAN {
			s += ' nolib'
		}
		$if f.typ is []LBAN {
			s += ' libarr'
		}
		$if f.typ is ?LBAN {
			s += ' libopt'
		}
		$if f.typ is map[string]LBAN {
			s += ' libmap'
		}
		$if f.typ in [LBAN, string] {
			s += ' in'
		}
		$if f.unaliased_typ is LBAN {
			s += ' ulib'
		}
		$if f.typ is $struct {
			s += ' struct'
		}
		$if f.typ is $option {
			s += ' option'
		}
		s += ' ' + sub(p.$(f.name))
		out << s
	}
	return out.join('; ')
}

fn sub[U](u U) string {
	$if U is Guard {
		return 'g'
	} $else $if U is LBAN {
		return 'l'
	}
	i := Invoker(Bound[U]{
		proto: u
	})
	return (i is Bound[U]).str()
}
'''
C['fields'] = FIELDS
MAIN = '''module main

import lib

DECL

fn conv(x TYPE) TYPE {
	return x
}

fn main() {
	v := VALUE
	println(lib.run(v, conv))
}
'''
MAINF = '''module main

import lib

DECL

struct Parent {
	one   int
	child TYPE
	lb    LMAIN
}

fn main() {
	v := VALUE
	println(lib.fields(Parent{
		child: v
	}))
}
'''
def norm(s): return re.sub(r'\n{3,}', '\n\n', s)
cells = []
def emit(name, main, lib, other=None, sub=False, names=('Ban', 'Zan')):
    for v, nm in (('c', names[0]), ('u', names[1])):
        d = f'{OUT}/{name}/{v}'; ld = d + ('/lib/sub' if sub else '/lib'); os.makedirs(ld)
        open(d + '/main.v', 'w').write(norm(main.replace('NAME', nm)))
        open(ld + ('/sub.v' if sub else '/lib.v'), 'w').write(norm(lib))
        open(d + '/v.mod', 'w').write("Module {\n\tname: 'prog'\n}\n")
        if other: os.makedirs(d + '/other'); open(d + '/other/other.v', 'w').write(other)
    cells.append(name)
def build(cn, tn, lk, sub=False):
    decl, typ, val = T[tn]; ldecl, lban, imp = LK[lk]; body = C[cn]
    if body.startswith('//import other\n'):
        body = body.split('\n', 1)[1]
        if 'other' not in imp: imp = 'import other\n'
        elif '{' in imp: return
    lib = 'module %s\n\n%s\n%s\n\n%s\n%s' % ('sub' if sub else 'lib', imp, ldecl, HEAD, body)
    lib = lib.replace("return 'DESC'", "return T.name" if tn in NOPRINT else "return '${v}'").replace('LBAN', lban)
    if cn == 'names' and tn in NOPRINT: pass
    main = (MAINF if cn == 'fields' else MAIN).replace('DECL', decl).replace('TYPE', typ).replace('VALUE', val)
    main = main.replace('LMAIN', {'Ban': 'lib.Ban', 'Ban[int]': 'lib.Ban[int]', 'other.Ban': 'other.Ban'}[lban] if lk not in ('se', 'ot', 'if', 'su') else 'string')
    if sub: main = main.replace('import lib', 'import lib.sub').replace('lib.', 'sub.').replace('import sub.sub', 'import lib.sub')
    emit(f'{cn}__{tn}__{lk}' + ('_sub' if sub else ''), main, lib, OTHER if 'other' in imp else None, sub)
for cn in C:
    for tn in T: build(cn, tn, 'st')
SUB = ['is', 'match', 'as', 'anyis', 'clofn', 'clohook', 'ctif', 'ctty', 'ctval', 'ctcase', 'fields', 'names', 'pair', 'getter']
for lk in LK:
    if lk == 'st': continue
    for cn in SUB:
        for tn in ['st', 'ar', 'as', 'en', 'ge', 'if', 'su', 'ai', 'sc']: build(cn, tn, lk)
for cn in SUB:
    for tn in ['st', 'ar', 'as', 'sc']: build(cn, tn, 'st', True)

# programs with a sum type or an error of main
def special(name, decl, lib, body, other=None):
    ldecl, lban, imp = LK['st']
    l = 'module lib\n\n%s\n\n%s\n%s' % (ldecl, HEAD.replace("return 'DESC'", "return '${v}'"), lib)
    emit('x_' + name, 'module main\n\nimport lib\n\n%s\n\nfn main() {\n%s\n}\n' % (decl, body), l.replace('LBAN', lban), other)
SUMD = 'struct NAME {\n\tn int\n}\n\nstruct Kick {\n\tn int\n}\n\ntype Act = NAME | Kick | int'
special('sumis', SUMD, "pub fn run[S, T](s S, t T) string {\n\treturn '${s is T} ${s !is T}'\n}", '\tprintln(lib.run(Act(NAME{ n: 7 }), NAME{}))\n\tprintln(lib.run(Act(Kick{ n: 7 }), NAME{}))\n\tprintln(lib.run(Act(NAME{ n: 7 }), 1))')
special('sumsmart', SUMD, "pub fn run[S, T](s S, t T) string {\n\tif s is T {\n\t\treturn desc(s)\n\t}\n\treturn 'none'\n}", '\tprintln(lib.run(Act(NAME{ n: 7 }), NAME{}))\n\tprintln(lib.run(Act(Kick{ n: 7 }), NAME{}))')
special('sumas', SUMD, "pub fn run[S, T](s S, t T) string {\n\tx := s as T\n\treturn desc(x)\n}", '\tprintln(lib.run(Act(NAME{ n: 7 }), NAME{}))\n\tprintln(lib.run(Act(Kick{ n: 7 }), Kick{}))')
special('summatch', SUMD, "pub fn run[S, T](s S, t T) string {\n\treturn match s {\n\t\tT { 'm ' + desc(s) }\n\t\telse { 'none' }\n\t}\n}", '\tprintln(lib.run(Act(NAME{ n: 7 }), NAME{}))\n\tprintln(lib.run(Act(Kick{ n: 7 }), NAME{}))')
special('sumbad', SUMD, "pub fn run[S, T](s S, t T) string {\n\tx := s as T\n\treturn desc(x)\n}", '\tprintln(lib.run(Act(Kick{ n: 7 }), NAME{}))')
GEND = 'struct NAME {\n\tn int\n}\n\nstruct Kick {\n\tn int\n}\n\ntype Act = lib.Bound[NAME] | Kick | []NAME | map[string]NAME'
special('sumgen', GEND, "pub fn run[S, T](s S, t T) string {\n\tm := match s {\n\t\tBound[T] { 'b' }\n\t\t[]T { 'a' }\n\t\telse { 'none' }\n\t}\n\treturn '${s is Bound[T]} ${s is []T} ${s is map[string]T} ${m}'\n}", '\tprintln(lib.run(Act(lib.Bound[NAME]{ proto: NAME{ n: 7 } }), NAME{}))\n\tprintln(lib.run(Act([NAME{ n: 7 }]), NAME{}))\n\tprintln(lib.run(Act(Kick{ n: 7 }), NAME{}))')
special('variants', SUMD, "pub fn run[S](s S) string {\n\tmut out := []string{}\n\t$for v in S.variants {\n\t\tif s is v {\n\t\t\tout << desc(s)\n\t\t}\n\t\t$if v.typ is LBAN {\n\t\t\tout << 'lib'\n\t\t}\n\t\t$if v.typ is Guard {\n\t\t\tout << 'guard'\n\t\t}\n\t}\n\treturn out.str()\n}", '\tprintln(lib.run(Act(NAME{ n: 7 })))\n\tprintln(lib.run(Act(Kick{ n: 7 })))\n\tprintln(lib.run(Act(3)))')
special('mainsumlib', 'struct NAME {\n\tn int\n}\n\ntype Act = NAME | lib.Ban', "pub fn run[S, T](s S, t T) string {\n\tm := match s {\n\t\tBan { 'lib ' + s.reason }\n\t\tT { 'main' }\n\t\telse { 'none' }\n\t}\n\treturn '${s is T} ${s is Ban} ${m}'\n}", "\tprintln(lib.run(Act(NAME{ n: 7 }), NAME{}))\n\tprintln(lib.run(Act(lib.Ban{ reason: 'r' }), NAME{}))")
ERRD = 'struct NAME {\n\tError\n\tn int\n}\n\nfn (e NAME) msg() string {\n\treturn \'boom${e.n}\'\n}\n\nstruct Kick {\n\tError\n}'
special('err', ERRD, "pub fn run[T](e IError, t T) string {\n\tm := match e {\n\t\tT { 'm' }\n\t\telse { 'none' }\n\t}\n\tif e is T {\n\t\treturn '${e is T} ${e !is T} ${m} ${e.msg()}'\n\t}\n\treturn '${e is T} ${e !is T} ${m}'\n}", '\tprintln(lib.run(IError(NAME{ n: 7 }), NAME{}))\n\tprintln(lib.run(IError(Kick{}), NAME{}))')
special('erras', ERRD, "pub fn run[T](e IError, t T) string {\n\tx := e as T\n\treturn x.msg()\n}", '\tprintln(lib.run(IError(NAME{ n: 7 }), NAME{}))')
special('errlib', ERRD, "pub struct Oops {\n\tError\n}\n\npub fn lit[T](e IError, t T) string {\n\treturn '${e is Oops} ${e is T}'\n}", '\tprintln(lib.lit(IError(NAME{ n: 7 }), NAME{}))\n\tprintln(lib.lit(IError(lib.Oops{}), NAME{}))')
special('ingeneric', 'struct NAME {\n\tn int\n}\n\nfn show[T](v T) string {\n\tmut o := T.name\n\t$if T is NAME {\n\t\to += \' main\'\n\t}\n\t$if T is lib.Ban {\n\t\to += \' lib\'\n\t}\n\t$if T is lib.Guard {\n\t\to += \' guard\'\n\t}\n\ti := lib.Invoker(lib.Bound[T]{\n\t\tproto: v\n\t})\n\treturn o + \' ${i is lib.Bound[T]} ${i is lib.Bound[NAME]} ${i is lib.Bound[lib.Ban]}\'\n}', '', '\tprintln(show(NAME{}))\n\tprintln(show(lib.Ban{}))\n\tprintln(show([NAME{}]))')
special('embed', "struct NAME {\n\tn int\n\treason string\n}\n\nfn (b NAME) check() string {\n\treturn 'main${b.n}'\n}\n\nstruct Outer {\n\tNAME\n\tk int\n}\n\nstruct Outer2 {\n\tlib.Ban\n\tk int\n}", "pub fn run[T](v T) string {\n\tmut o := ''\n\t$if T is Guard {\n\t\to += 'guard ' + v.check() + Guard(v).check()\n\t}\n\t$if T is Reasoned {\n\t\to += ' reasoned ' + v.reason\n\t}\n\treturn o\n}", "\tprintln(lib.run(Outer{ NAME: NAME{ n: 3, reason: 'q' } }))\n\tprintln(lib.run(Outer2{}))")
special('json', 'import x.json2\nimport json\n\nstruct NAME {\n\tn int\n}\n\nstruct P {\n\tb NAME\n\tl []NAME\n\to ?NAME\n\tm map[string]NAME\n}'.replace('import x.json2\nimport json\n\n', ''), "", "\tprintln(typeof(NAME{}).name)")
special('three', 'struct NAME {\n\tn int\n}', "pub fn run[A, B](a A, b B) string {\n\ti := Invoker(Pair[A, B]{\n\t\ta: a\n\t\tb: b\n\t})\n\treturn '${i is Pair[A, B]} ${i is Pair[B, A]} ${i is Pair[Ban, A]} ${i is Pair[A, Ban]} ${A.name} ${B.name}'\n}", '\tprintln(lib.run(NAME{}, lib.Ban{}))\n\tprintln(lib.run(lib.Ban{}, NAME{}))\n\tprintln(lib.run(NAME{}, NAME{}))')

# second round: small programs, one question each
ONE = 'struct NAME {\n\tn int\n}'
def y(name, decl, lib, body, ban=LK['st'][0], other=None, imp=''):
    l = 'module lib\n\n%s\n\n%s\n\n%s\n%s' % (imp, ban, HEAD.replace('item LBAN', 'item Ban' if ban else 'item int').replace("return 'DESC'", "return '${v}'"), lib)
    emit('y_' + name, 'module main\n\nimport lib\n%s\n%s\n\nfn main() {\n%s\n}\n' % ('import other as _\n' if other and not imp else '', decl, body), l.replace('LBAN', 'Ban'), other)
MP = "pub fn run[T](v T) string {\n\ti := Invoker(Bound[T]{\n\t\tproto: v\n\t})\n\treturn match i {\n\t\tBound[T] { desc(i.proto) }\n\t\telse { 'none' }\n\t}\n}"
MN = "pub fn run[T](v T) string {\n\ti := Invoker(Bound[T]{\n\t\tproto: v\n\t})\n\treturn match i {\n\t\tBound[T] { 'm' }\n\t\telse { 'none' }\n\t}\n}"
P1 = '\tprintln(lib.run(NAME{ n: 7 }))'
y('match_proto', ONE, MP, P1)
y('match_proto_third', ONE, MP, P1, ban='', other=OTHER)
y('match_third', ONE, MN, P1, ban='', other=OTHER)
y('match_proto_third_imp', ONE, MP + '\n\npub fn o() other.Ban {\n\treturn other.Ban{}\n}', P1, ban='', other=OTHER, imp='import other')
SMP = MP.replace('Bound[T]', 'other.Bound[T]'); SMN = MN.replace('Bound[T]', 'other.Bound[T]')
y('sel_proto', ONE, SMP, P1, other=OTHER.replace('struct Ban {', 'struct Bax {').replace('b Ban)', 'b Bax)'), imp='import other')
y('sel_proto_third', ONE, SMP, P1, ban='', other=OTHER, imp='import other')
y('sel_third', ONE, SMN, P1, ban='', other=OTHER, imp='import other')
y('is_third', ONE, "pub fn run[T](v T) string {\n\ti := Invoker(Bound[T]{\n\t\tproto: v\n\t})\n\tif i is Bound[T] {\n\t\treturn desc(i.proto)\n\t}\n\treturn 'none'\n}", P1, ban='', other=OTHER)
y('match_stmt', ONE, "pub fn run[T](v T) string {\n\ti := Invoker(Bound[T]{\n\t\tproto: v\n\t})\n\tmatch i {\n\t\tBound[T] {\n\t\t\tp := i.proto\n\t\t\treturn desc(p)\n\t\t}\n\t\telse {}\n\t}\n\treturn 'none'\n}", P1)
for nm, ty, val in (('arr', '[]%s', '[NAME{ n: 7 }]'), ('map', 'map[string]%s', "{\n\t\t'a': NAME{ n: 7 }\n\t}"), ('fix', '[2]%s', '[NAME{ n: 7 }, NAME{}]!'), ('box', 'lib.Bound[%s]', 'lib.Bound[NAME]{ proto: NAME{ n: 7 } }'), ('opt', '[]?%s', '[?NAME(NAME{ n: 7 })]'), ('arr2', '[][]%s', '[[NAME{ n: 7 }]]')):
    d = ONE + '\n\ntype Act = ' + ty % 'NAME' + ' | int'; lt = (ty % 'T').replace('lib.', '')
    b = '\tprintln(lib.run(Act(%s), NAME{}))\n\tprintln(lib.run(Act(5), NAME{}))' % val
    y('sum_is_' + nm, d, "pub fn run[S, T](s S, t T) string {\n\treturn '${s is %s} ${s !is %s}'\n}" % (lt, lt), b)
    y('sum_match_' + nm, d, "pub fn run[S, T](s S, t T) string {\n\treturn match s {\n\t\t%s { 'm' }\n\t\telse { 'none' }\n\t}\n}" % lt, b)
    y('sum_as_' + nm, d, "pub fn run[S, T](s S, t T) string {\n\tx := s as %s\n\treturn desc(x)\n}" % lt, b)
    y('sum_is_third_' + nm, d, "pub fn run[S, T](s S, t T) string {\n\treturn '${s is %s} ${s !is %s}'\n}" % (lt, lt), b, ban='', other=OTHER)
    y('sum_var_' + nm, d, "pub fn run[S, T](s S, t T) string {\n\tmut o := ''\n\t$for v in S.variants {\n\t\tif s is v {\n\t\t\to += desc(s)\n\t\t}\n\t}\n\treturn o\n}", b)
y('unal_is', ONE, "pub fn run[T](v T) string {\n\t$if T.unaliased_typ is Ban {\n\t\treturn 'lib'\n\t} $else {\n\t\treturn 'other'\n\t}\n}", P1)
y('unal_is_fails', ONE, "pub fn run[T](v T) string {\n\t$if T.unaliased_typ is Ban {\n\t\treturn v.reason\n\t} $else {\n\t\treturn 'other'\n\t}\n}", P1)
y('unal_field', ONE + '\n\nstruct Par {\n\ta NAME\n\tb int\n\tc lib.Ban\n}', "pub fn run[T](v T) string {\n\tmut o := ''\n\t$for f in T.fields {\n\t\t$if f.unaliased_typ is Ban {\n\t\t\to += f.name\n\t\t}\n\t}\n\treturn o\n}", '\tprintln(lib.run(Par{}))')
y('var_typ', ONE + '\n\nstruct Kick {}\n\ntype Act = NAME | Kick | int | lib.Ban', "pub fn run[T](v T) string {\n\tmut o := ''\n\t$for x in T.variants {\n\t\t$if x.typ is Ban {\n\t\t\to += typeof(x.typ).name + ' '\n\t\t}\n\t}\n\treturn o\n}", '\tprintln(lib.run(Act(1)))')
y('var_guard', ONE + '\n\nstruct Kick {}\n\ntype Act = NAME | Kick | int | lib.Ban', "pub fn run[T](v T) string {\n\tmut o := ''\n\t$for x in T.variants {\n\t\t$if x.typ is Guard {\n\t\t\to += typeof(x.typ).name + ' '\n\t\t}\n\t}\n\treturn o\n}", '\tprintln(lib.run(Act(1)))')
y('var_typ_kick', ONE + '\n\nstruct Kick {}\n\ntype Act = NAME | Kick', "pub fn run[T](v T) string {\n\tmut o := ''\n\t$for x in T.variants {\n\t\t$if x.typ is Ban {\n\t\t\tif v is x {\n\t\t\t\to += v.reason\n\t\t\t}\n\t\t}\n\t}\n\treturn o + '.'\n}", '\tprintln(lib.run(Act(NAME{})))')
for k, dd, vv in (('int', 'type NAME = int', 'NAME(7)'), ('struct', 'struct Under {\n\tn int\n}\n\ntype NAME = Under', 'NAME(Under{ n: 7 })'), ('arr', 'type NAME = []int', 'NAME([7])'), ('enum', 'enum NAME {\n\ta\n\tb\n}', 'NAME.b'), ('sum', 'type NAME = int | string', 'NAME(7)')):
    pr = '\tprintln(lib.run(%s))' % vv
    y('al_guard_' + k, dd, "pub fn run[T](v T) string {\n\t$if T is Guard {\n\t\treturn 'guard'\n\t}\n\treturn 'no'\n}", pr)
    y('al_guardcall_' + k, dd, "pub fn run[T](v T) string {\n\t$if T is Guard {\n\t\treturn v.check()\n\t} $else {\n\t\treturn 'no'\n\t}\n}", pr)
    y('al_field_' + k, dd + '\n\nstruct Par {\n\tx NAME\n}', "pub fn run[T](v T) string {\n\t$for f in T.fields {\n\t\t$if f.typ is Guard {\n\t\t\treturn v.$(f.name).check()\n\t\t}\n\t}\n\treturn 'no'\n}", '\tprintln(lib.run(Par{ x: %s }))' % vv)
    y('al_reason_' + k, dd, "pub fn run[T](v T) string {\n\t$if T is Reasoned {\n\t\treturn 'reasoned'\n\t}\n\treturn 'no'\n}", pr)
    y('al_clo_' + k, dd, "pub fn run[T](v T, f fn (T) int) int {\n\tg := fn [v, f] [T]() int {\n\t\treturn f(v)\n\t}\n\treturn g()\n}", '\tprintln(lib.run(%s, fn (x NAME) int {\n\t\treturn 3\n\t}))' % vv)
y('pair_int', ONE, "pub fn run[T](v T) string {\n\ti := Invoker(Pair[T, Ban]{\n\t\ta: v\n\t})\n\treturn '${i is Pair[T, Ban]}'\n}", '\tprintln(lib.run(5))\n\tprintln(lib.run(NAME{}))')
y('need', ONE + "\n\nfn (b NAME) check() string {\n\treturn 'mine'\n}", "pub fn need[G Guard](g G) string {\n\treturn g.check()\n}\n\npub fn run[T](v T) string {\n\treturn need(v)\n}", P1 + '\n\tprintln(lib.need(NAME{}))')
y('need_reject', ONE, "pub fn need[G Guard](g G) string {\n\treturn g.check()\n}\n\npub fn run[T](v T) string {\n\treturn need(v)\n}", P1)
y('asarr', ONE, "pub fn run[T](v T) string {\n\ta := Any([v])\n\tx := a as []T\n\treturn desc(x)\n}", P1)
y('sum_smart', ONE + '\n\nstruct Kick {}\n\ntype Act = NAME | Kick', "pub fn run[S, T](s S, t T) string {\n\tif s is T {\n\t\treturn desc(s)\n\t}\n\treturn 'none'\n}", '\tprintln(lib.run(Act(NAME{ n: 7 }), NAME{}))')
def std(name, main, names): emit('y_std_' + name, main, 'module lib\n', None, False, names)
std('toml_time', "module main\n\nimport toml\n\nstruct NAME {\n\th int\n}\n\nstruct Cfg {\n\tt NAME\n}\n\nfn main() {\n\tc := toml.decode[Cfg]('[t]\\nh = 3\\n')!\n\tprintln(c.t.h)\n\tprint(toml.encode(c))\n}\n", ('Time', 'Zime'))
std('toml_any', "module main\n\nimport toml\n\nstruct NAME {\n\th int\n}\n\nstruct Cfg {\n\tt NAME\n\tl []NAME\n}\n\nfn main() {\n\tc := toml.decode[Cfg]('[t]\\nh = 3\\n[[l]]\\nh = 4\\n')!\n\tprintln('${c.t.h} ${c.l.len}')\n}\n", ('Any', 'Zny'))
std('cbor', "module main\n\nimport encoding.cbor\n\nstruct NAME {\npub mut:\n\tx int\n}\n\nfn main() {\n\tb := cbor.encode[NAME](NAME{ x: 5 }, cbor.EncodeOpts{})!\n\tv := cbor.decode[NAME](b, cbor.DecodeOpts{})!\n\tprintln(v.x)\n}\n", ('Value', 'Zalue'))
std('cbor_raw', "module main\n\nimport encoding.cbor\n\nstruct NAME {\npub mut:\n\tx int\n}\n\nfn main() {\n\tb := cbor.encode[NAME](NAME{ x: 5 }, cbor.EncodeOpts{})!\n\tv := cbor.decode[NAME](b, cbor.DecodeOpts{})!\n\tprintln(v.x)\n}\n", ('RawMessage', 'ZawMessage'))
std('json2', "module main\n\nimport json2\n\nstruct Item {\n\tx int\n}\n\ntype NAME = int | string | []Item | map[string]Item\n\nstruct Holder {\n\ta NAME\n\tb []NAME\n}\n\nfn main() {\n\ts := json2.encode(Holder{ a: NAME([Item{ x: 4 }]), b: [NAME(3), NAME('q')] })\n\tprintln(s)\n\th := json2.decode[Holder](s)!\n\tprintln(json2.encode(h))\n\tprintln(json2.encode(json2.decode[NAME]('{\"k\": {\"x\": 9}}')!))\n}\n", ('Any', 'Zny'))
std('json2_enc', "module main\n\nimport json2\n\nstruct NAME {\n\tx int\n}\n\ntype Act = NAME | []NAME | map[string]NAME | int\n\nfn main() {\n\tprintln(json2.encode(Act(NAME{ x: 1 })))\n\tprintln(json2.encode(Act([NAME{ x: 1 }])))\n\tprintln(json2.encode(Act({\n\t\t'a': NAME{ x: 1 }\n\t})))\n\tprintln(json2.encode(json2.decode[Act]('[{\"x\": 2}]')!))\n}\n", ('Encoder', 'Zncoder'))

# third round: an alias of main with the name of a type of lib, and `$if T is <its target>`
PL = """module lib

%s

pub fn plain[T](v T) string {
	$if T is TY {
		return 'yes'
	} $else {
		return 'no'
	}
}

pub fn group[T](v T) string {
	$if T is GROUP {
		return 'yes'
	} $else {
		return 'no'
	}
}

pub fn list[T](v T) string {
	$if T is []TY {
		return 'yes'
	} $else {
		return 'no'
	}
}

pub fn isin[T](v T) string {
	$if T in [f32, TY] {
		return 'yes'
	} $else {
		return 'no'
	}
}

pub fn unal[T](v T) string {
	$if T.unaliased_typ is TY {
		return 'yes'
	} $else {
		return 'no'
	}
}

pub fn isalias[T](v T) string {
	$if T is $alias {
		return 'yes'
	} $else {
		return 'no'
	}
}

pub fn field[T](v T) string {
	mut o := ''
	$for f in T.fields {
		$if f.typ is TY {
			o += f.name
		}
	}
	return o + '.'
}
"""
PM = "module main\n\nimport lib\n\ntype NAME = TY\n\nstruct Par {\n\ta NAME\n\tb TY\n\tc bool\n}\n\nfn main() {\n\tv := VAL\n\tprintln('plain ${lib.plain(v)}')\n\tprintln('group ${lib.group(v)}')\n\tprintln('list ${lib.list([v])}')\n\tprintln('in ${lib.isin(v)}')\n\tprintln('unal ${lib.unal(v)}')\n\tprintln('alias ${lib.isalias(v)}')\n\tprintln('field ${lib.field(Par{ a: v })}')\n}\n"
for k, ty, val, gr in (('str', 'string', "NAME('q')", '$string'), ('int', 'int', 'NAME(7)', '$int'), ('arr', '[]int', 'NAME([7])', '$array'), ('map', 'map[string]int', "NAME({\n\t\t'a': 1\n\t})", '$map'), ('st', 'Under', 'NAME(Under{ n: 7 })', '$struct')):
    for lk2, ld in (('same', 'pub type Ban = TY'), ('other', 'pub type Ban = f64'), ('struct', 'pub struct Ban {\npub:\n\treason string\n}')):
        und = ty == 'Under'
        lt = PL % (ld.replace('TY', 'Under') if und else ld)
        if und: lt = lt.replace('module lib\n', 'module lib\n\npub struct Under {\npub:\n\tn int\n}\n')
        m = PM.replace('NAME = TY', 'NAME = lib.Under').replace('b TY', 'b lib.Under').replace('NAME(Under{', 'NAME(lib.Under{') if und else PM
        emit(f'x_z_{k}_{lk2}', m.replace('VAL', val.replace('NAME(Under{', 'NAME(lib.Under{')).replace('TY', ty), lt.replace('GROUP', gr).replace('TY', ty))
def stdz(name, main, names, page=None):
    emit('x_z_std_' + name, main, 'module lib\n', None, False, names)
    if page:
        for v in 'cu':
            os.makedirs(f'{OUT}/x_z_std_{name}/{v}/templates'); open(f'{OUT}/x_z_std_{name}/{v}/templates/page.html', 'w').write(page)
RH = ('RawHtml', 'ZawHtml')
stdz('veb_filter', "module main\n\nimport veb\n\ntype NAME = string\n\nfn main() {\n\tprintln(veb.filter_html(NAME('<script>x</script>')))\n\tprintln(veb.filter_html(veb.RawHtml('<b>ok</b>')))\n\tprintln(veb.filter_html('<i>p</i>'))\n}\n", RH)
stdz('veb_page', "module main\n\nimport net.http\nimport veb\n\ntype NAME = string\n\nstruct Context {\n\tveb.Context\n}\n\nstruct App {\n\tcomment NAME\n}\n\n@['/page']\nfn (app &App) page(mut ctx Context) veb.Result {\n\treturn $veb.html('templates/page.html')\n}\n\nfn main() {\n\tmut app := &App{\n\t\tcomment: NAME('<script>alert(1)</script>')\n\t}\n\tctx := veb.render_request[App, Context](mut app, http.Request{\n\t\turl: '/page'\n\t})!\n\tprintln(ctx.res.body)\n}\n", RH, '<p>@{app.comment}</p>\n')
stdz('json2_any', "module main\n\nimport json2\n\ntype NAME = string\n\nstruct P {\n\ta NAME\n\tb []NAME\n}\n\nfn main() {\n\ts := json2.encode(P{ a: NAME('x'), b: [NAME('y')] })\n\tprintln(s)\n\tp := json2.decode[P](s)!\n\tprintln(string(p.a))\n\tprintln(json2.encode(NAME('z')))\n}\n", ('Any', 'Zny'))
stdz('toml_any', "module main\n\nimport toml\n\ntype NAME = string\n\nstruct P {\n\ta NAME\n\tn int\n}\n\nfn main() {\n\tp := toml.decode[P]('a = \"x\"\\nn = 2\\n')!\n\tprintln('${string(p.a)} ${p.n}')\n\tprintln(toml.encode(p))\n}\n", ('Any', 'Zny'))
stdz('toml_time', "module main\n\nimport toml\n\ntype NAME = string\n\nstruct P {\n\ta NAME\n\tn int\n}\n\nfn main() {\n\tp := toml.decode[P]('a = \"x\"\\nn = 2\\n')!\n\tprintln('${string(p.a)} ${p.n}')\n\tprintln(toml.encode(p))\n}\n", ('Time', 'Zime'))
stdz('cbor_value', "module main\n\nimport encoding.cbor\n\ntype NAME = string\n\nfn main() {\n\tb := cbor.encode[NAME](NAME('x'), cbor.EncodeOpts{})!\n\tprintln(b)\n\tprintln(string(cbor.decode[NAME](b, cbor.DecodeOpts{})!))\n}\n", ('Value', 'Zalue'))
stdz('cbor_raw', "module main\n\nimport encoding.cbor\n\ntype NAME = []u8\n\nfn main() {\n\tb := cbor.encode[NAME](NAME([u8(1), 2]), cbor.EncodeOpts{})!\n\tprintln(b)\n}\n", ('RawMessage', 'ZawMessage'))
print('\n'.join(cells))
