#!/usr/bin/env python3
# callbacks.py <base compiler> <new compiler> <result dir> <work dir> <minutes>
# Which instance does callee(E) call? For each alias kind, context, callee and argument expression E, with both
# compilers. The cells that do not compile are found in the messages and removed, so that they do not hide the others.
import os, re, sys, subprocess, itertools, time, threading, queue, shutil
BASE, NEW, RES, WORK, MINUTES = sys.argv[1:6]
DEADLINE = time.time() + 60 * float(MINUTES)

SCALAR = 'U'
KINDS = {
 'int':    ('type Id = int\nfn (i Id) tag() string { return "tag" }\n', 'Id(1)', 'Id', '{}', 'Id', True),
 'alias2': ('type Raw = int\ntype Id = Raw\nfn (i Id) tag() string { return "tag" }\n', 'Id(1)', 'Id', '{}', 'Id', True),
 'struct': ('struct Pt {\n\tx int\n}\ntype Id = Pt\nfn (i Id) tag() string { return "tag" }\n', 'Id(Pt{1})', 'Id', '{}', 'Id', True),
 'mod':    ('type Unused = int\n', 'time.Duration(5)', 'time.Duration', '{}', 'time.Duration', False),
 'array':  ('type Id = []int\n', 'Id([1])', 'Id', '[]{}', 'int', False),
 'map':    ("type Id = map[string]int\n", "Id({'a': 1})", 'Id', 'map[string]{}', 'int', False),
 'fnk':    ('type Id = fn (int) int\nfn inc(x int) int { return x + 1 }\n', 'Id(inc)', 'Id', 'fn ({}) {}', 'int', False),
 'fixed':  ('type Id = [2]int\n', 'Id([1, 2]!)', 'Id', '[2]{}', 'int', False),
 'sum':    ('type Num = int | string\ntype Id = Num\n', 'Id(Num(1))', 'Id', None, None, False),
 'enum':   ('enum Col {\n\tred\n\tgreen\n}\ntype Id = Col\n', 'Id(Col.red)', 'Id', None, None, False),
 'arrid':  ('type Raw = int\ntype Id = []Raw\n', 'Id([Raw(1)])', 'Id', '[]{}', 'Raw', False),
 'mapid':  ("type Raw = int\ntype Id = map[string]Raw\n", "Id({'a': Raw(1)})", 'Id', 'map[string]{}', 'Raw', False),
 'gsid':   ('struct Bx[T] {\n\tb T\n}\ntype Raw = int\ntype Id = Bx[Raw]\n', 'Id(Bx[Raw]{1})', 'Id', 'Bx[{}]', 'Raw', False),
 # only for the operations: strings, floats, aliases with operators of their own
 'str':    ('type Id = string\n', "Id('a')", 'Id', '{}', 'Id', False),
 'float':  ('type Id = f64\n', 'Id(1.5)', 'Id', '{}', 'Id', False),
 'opint':  ('type Id = int\nfn (a Id) + (b Id) Id { return Id(int(a) * int(b)) }\n', 'Id(1)', 'Id', '{}', 'Id', False),
 'opst':   ('struct Pt {\n\tx int\n}\ntype Id = Pt\nfn (a Id) + (b Id) Id { return Id(Pt{a.x + b.x}) }\n', 'Id(Pt{1})', 'Id', '{}', 'Id', False),
 'strid':  ('type Id = int\nfn (i Id) str() string { return "id" }\n', 'Id(1)', 'Id', '{}', 'Id', False),
 'gstruct':('struct Bx[T] {\n\tb T\n}\ntype Id = Bx[int]\n', 'Id(Bx[int]{1})', 'Id', 'Bx[{}]', 'int', False),
}
LIB = '''
struct Holder[T] {
	value T
	arr   []T
	m     map[string]T
}
fn (h Holder[T]) get() T { return h.value }
fn (h Holder[T]) opt() ?T { return h.value }
fn (h Holder[T]) res() !T { return h.value }
fn (h &Holder[T]) ref() &T { return &h.value }
fn (h Holder[T]) all() []T { return h.arr }
fn (h Holder[T]) dict() map[string]T { return h.m }
fn (h Holder[T]) id[U](u U) U { return u }
fn (h Holder[T]) list[U](u U) []U { return [u] }
fn (h Holder[T]) wrap() Holder[T] { return h }
fn (h Holder[T]) pair() (T, string) { return h.value, 'p' }
fn (h Holder[T]) names[U](u U) string { return U.name }
fn (h Holder[T]) tagm[U](u U) string { return u.tag() }
struct Plain { v ALIAS }
fn (p Plain) names[U](u U) string { return U.name }
fn one[U](u U) string { return U.name }
fn tagf[U](u U) string { return u.tag() }
fn idf[U](u U) U { return u }
fn listf[U](u U) []U { return [u] }
fn optf[U](u U) ?U { return u }
fn resf[U](u U) !U { return u }
fn wrapf[U](u U) Holder[U] { return Holder[U]{value: u} }
struct Outer { Holder[ALIAS] }
struct Nest { h Holder[ALIAS] }
interface Getter[T] { get() T }
fn mkh() Holder[ALIAS] { return Holder[ALIAS]{ value: VALUE, arr: [VALUE, VALUE], m: {'a': VALUE} } }
'''
# label, expression, type ({} = the alias), only in main
E = [
 ('field', 'h.value', '{}', 0), ('get', 'h.get()', '{}', 0), ('index', 'h.arr[0]', '{}', 0),
 ('slice', 'h.arr[1..]', '[]{}', 0), ('or', 'h.opt() or { h.value }', '{}', 0), ('optq', 'h.opt()?', '{}', 0),
 ('resb', 'h.res()!', '{}', 0), ('opt', 'h.opt()', '?{}', 0), ('ref', 'h.ref()', '&{}', 0), ('deref', '*h.ref()', '{}', 0),
 ('all', 'h.all()', '[]{}', 0), ('arr', 'h.arr', '[]{}', 0), ('dict', 'h.dict()', 'map[string]{}', 0), ('m', 'h.m', 'map[string]{}', 0),
 ('first', 'h.arr.first()', '{}', 0), ('last', 'h.all().last()', '{}', 0), ('mapit', 'h.arr.map(it)', '[]{}', 0),
 ('mapit0', 'h.arr.map(it)[0]', '{}', 0), ('filter', 'h.arr.filter(true)', '[]{}', 0), ('clone', 'h.arr.clone()', '[]{}', 0),
 ('hid', 'h.id(h.value)', '{}', 0), ('hid2', 'h.id(h.id(h.value))', '{}', 0), ('hid3', 'h.id(h.id(h.id(h.value)))', '{}', 0),
 ('fid', 'idf(h.value)', '{}', 0), ('fid2', 'idf(idf(h.value))', '{}', 0), ('fid3', 'idf(idf(idf(h.get())))', '{}', 0),
 ('mix', 'idf(h.id(h.get()))', '{}', 0), ('mix2', 'h.id(idf(h.get()))', '{}', 0),
 ('foptor', 'optf(h.value) or { h.value }', '{}', 0), ('foptq', 'optf(h.get())?', '{}', 0), ('fresb', 'resf(h.get())!', '{}', 0),
 ('fopt', 'optf(h.value)', '?{}', 0), ('optopt', 'idf(optf(h.get()) or { h.value })', '{}', 0),
 ('paren', '(h.value)', '{}', 0), ('ifx', 'if h.arr.len > 0 { h.value } else { h.arr[0] }', '{}', 0),
 ('ifcall', 'if h.arr.len > 0 { h.get() } else { h.arr[0] }', '{}', 0),
 ('matchx', "match h.arr.len { 0 { h.value } else { h.get() } }", '{}', 0), ('unsafex', 'unsafe { h.value }', '{}', 0),
 ('mapidx', "h.m['a']", '{}', 0), ('mapor', "h.m['a'] or { h.value }", '{}', 0), ('arror', 'h.arr[0] or { h.value }', '{}', 0),
 ('lit', '[h.value]', '[]{}', 0), ('litget', '[h.get()]', '[]{}', 0), ('maplit', "{'k': h.value}", 'map[string]{}', 0),
 ('maplitget', "{'k': h.get()}", 'map[string]{}', 0),
 ('wrap', 'h.wrap()', 'Holder[{}]', 0), ('wrapv', 'h.wrap().value', '{}', 0), ('wrapg', 'h.wrap().get()', '{}', 0),
 ('fwrap', 'wrapf(h.value)', 'Holder[{}]', 0), ('fwrapget', 'wrapf(h.get())', 'Holder[{}]', 0), ('fwrapg', 'wrapf(h.get()).get()', '{}', 0),
 ('hlist', 'h.list(h.value)', '[]{}', 0), ('hlist0', 'h.list(h.get())[0]', '{}', 0), ('flist', 'listf(h.get())', '[]{}', 0),
 ('flist0', 'listf(h.value)[0]', '{}', 0), ('init', 'Holder{ value: h.value }', 'Holder[{}]', 0), ('initget', 'Holder{ value: h.get() }', 'Holder[{}]', 0),
 ('dump', 'dump(h.value)', '{}', 0), ('addr', '&h.value', '&{}', 0),
 ('embed', 'o.value', '{}', 1), ('embedget', 'o.get()', '{}', 1), ('nest', 'n.h.value', '{}', 1), ('nestget', 'n.h.get()', '{}', 1),
 ('iface', 'ig.get()', '{}', 1), ('closure', 'cb()', '{}', 1), ('cast', 'VALUE', '{}', 1), ('castid', 'idf(VALUE)', '{}', 1),
 ('casthid', 'h.id(VALUE)', '{}', 1), ('castgid', 'g.id(g.id(VALUE))', '{}', 1), ('plainv', 'p.v', '{}', 1), ('ghid', 'g.id(h.get())', '{}', 1),
 ('arrh', '[h][0].value', '{}', 1), ('arrhget', '[h][0].get()', '{}', 1), ('const', 'dflt', '{}', 1), ('ctor', 'mkh().value', '{}', 1),
 ('ctorget', 'mkh().get()', '{}', 1), ('spawn', '(spawn h.get()).wait()', '{}', 1),
]
SETS = [('g', "\tg := Holder[string]{value: 'q'}\n"), ('p', '\tp := Plain{VALUE}\n'), ('o', '\to := Outer{ Holder: h }\n'), ('n', '\tn := Nest{h}\n'),
 ('ig', '\tig := Getter[ALIAS](h)\n'), ('cb', '\tcb := fn [h] () ALIAS { return h.value }\n')]
def mainset(text, alias, value):
    # only the locals that the item uses: one that does not compile must not hide the others
    out = "\th := Holder[ALIAS]{ value: VALUE, arr: [VALUE, VALUE], m: {'a': VALUE} }\n\t_ = h\n" + ''.join(l for v, l in SETS if re.search(r'(?<![\w.])' + v + r'[.(]', text))
    return out.replace('ALIAS', alias).replace('VALUE', value)
COMP = [('_v', '{}'), ('_a', '[]{}'), ('_o', '?{}'), ('_m', 'map[string]{}'), ('_p', '&{}')]

def comp_decl(pat):
    p = pat if pat else 'U'
    out = ''
    for n, shape in COMP:
        t = shape.format(p.replace('{}', 'U'))
        out += f'fn comp{n}[U](x {t}) string {{ return U.name }}\nfn (h Holder[T]) comp{n}[U](x {t}) string {{ return U.name }}\n'
    return out

def program(kind, ctx, items):
    decl, value, alias, pat, _, _ = KINDS[kind]
    comp = kind not in ('sum', 'enum') and any(i[1].startswith('comp') or '.comp' in i[1] for i in items)
    src = 'module main\n\n' + ('import time\n\n' if kind == 'mod' else '') + decl
    src += LIB.replace('ALIAS', alias).replace('VALUE', value) + 'const dflt = ' + value + '\n'
    if comp: src += comp_decl(pat)
    if not any('.tag' in i[1] or 'tagf' in i[1] for i in items):
        src = '\n'.join(l for l in src.split('\n') if 'tag' not in l)
    calls = []
    for k, (label, callee, expr, want, var) in enumerate(items):
        e = expr.replace('VALUE', value)
        ret = '?string' if e.endswith('?') or '?)' in e else ('!string' if e.endswith('!') or '!)' in e else 'string')
        body = '\t' + e + '\n' if var == 's' else f'\tx := {e}\n\treturn {callee}(x)\n' if var else f'\treturn {callee}({e})\n'
        tail = " or { 'none' }" if ret != 'string' else ''
        if ctx == 'main':
            src += f'fn cell{k}x() {ret} {{\n' + mainset(callee + '(' + expr, alias, value) + body + '}\n'
            calls.append(f'cell{k}x(){tail}')
        elif ctx == 'method':
            src += f'fn (h Holder[T]) cell{k}x() {ret} {{\n' + body + '}\n'
            calls.append(f'mkh().cell{k}x(){tail}')
        elif ctx == 'gfn':
            src += f'fn cell{k}x[T](h Holder[T]) {ret} {{\n' + body + '}\n'
            calls.append(f'cell{k}x(mkh()){tail}')
        elif ctx == 'closure':
            cap = ', g' if re.search(r'(?<![\w.])g[.(]', callee + '(' + expr) else ''
            src += f'fn cell{k}x() {ret} {{\n' + mainset(callee + '(' + expr, alias, value) + f'\tf := fn [h{cap}] () {ret} {{\n' + body + '\t}\n\treturn f()' + ('?' if ret[0] == '?' else '!' if ret[0] == '!' else '') + '\n}\n'
            calls.append(f'cell{k}x(){tail}')
    src += 'fn main() {\n' + ''.join(f"\tprintln('{k}|' + ({c}))\n" for k, c in enumerate(calls)) + '}\n'
    return src

lock = threading.Lock(); seq = itertools.count(); runs = [0]
def run(comp, src):
    k = next(seq); d = f'{WORK}/r{k}'; os.makedirs(d + '/c')
    open(d + '/x.v', 'w').write(src)
    env = dict(os.environ, VTMP=d + '/c', VCACHE=d + '/c')
    for v in ('CI', 'GITHUB_JOB', 'GITHUB_ACTIONS'): env.pop(v, None)
    try:
        p = subprocess.run([comp, 'run', 'x.v'], cwd=d, env=env, stdin=subprocess.DEVNULL, capture_output=True, timeout=90)
        r = p.returncode, p.stdout.decode('utf8', 'replace'), p.stderr.decode('utf8', 'replace')
    except subprocess.TimeoutExpired: r = 124, '', 'timeout'
    with lock: runs[0] += 1
    shutil.rmtree(d, ignore_errors=True); return r

results = {}
def note(items, which, value):
    with lock:
        for i, v in zip(items, value): results.setdefault(i, {})[which] = v
def failing(src, err, n):
    # the cells that the messages of the V compiler (by line) and of the C compiler (by function) name
    bad = {}; lines = src.split('\n'); fn = None
    for l in err.split('\n'):
        m = re.search(r'x\.v:(\d+):\d+: error: (.*)', l)
        if m:
            k = min(int(m[1]), len(lines)) - 1
            while k >= 0:
                c = re.search(r'cell(\d+)x', lines[k])
                if c: bad.setdefault(int(c[1]), 'V ' + m[2][:150]); break
                if lines[k].startswith('fn '): break
                k -= 1
            continue
        m = re.search(r'In function \W*(\w+)', l)
        if m: fn = re.search(r'cell(\d+)x', m[1]); continue
        m = re.search(r'src\.c:\d+:\d+: error: (.*)', l)
        if m and fn: bad.setdefault(int(fn[1]), 'C ' + re.sub(r'[\u2018\u2019]', '`', m[1])[:150])
    return {k: v for k, v in bad.items() if k < n}
def solve(which, comp, kind, ctx, items):
    while items:
        keys = [(kind, ctx) + i for i in items]
        if time.time() > DEADLINE: return note(keys, which, ['NOT-RUN'] * len(keys))
        src = program(kind, ctx, items); rc, out, err = run(comp, src)
        got = dict(l.split('|', 1) for l in out.split('\n') if re.match(r'\d+\|', l))
        if rc == 0 and len(got) == len(items): return note(keys, which, [got[str(k)] for k in range(len(items))])
        bad = failing(src, err, len(items))
        if not bad and got:
            k = min(k for k in range(len(items) + 1) if str(k) not in got)
            if k < len(items): bad = {k: 'RUN ' + err.strip()[-150:].replace('\n', ' ')}
        if not bad and len(items) == 1: bad = {0: ' '.join([l for l in err.split('\n') if 'error' in l][:2])[:170] or 'no message'}
        if not bad:
            n = (len(items) + 1) // 2; work.put((which, comp, kind, ctx, items[:n])); items = items[n:]; continue
        note([keys[k] for k in bad], which, [f'ERR rc={rc} {v}' for v in bad.values()])
        items = [i for k, i in enumerate(items) if k not in bad]

work = queue.Queue()
cells = {}
def add(kind, ctx, callee, es, var):
    alias = KINDS[kind][2]
    items = [(l, callee, e, w if w.startswith('=') else w.replace('{}', alias), var) for l, e, w, m in es if ctx in ('main', 'closure') or not m]
    if ctx == 'closure': items = [i for i in items if 'o.' not in i[2][:2] and 'n.h' not in i[2] and i[2] not in ('ig.get()', 'cb()', 'p.v')]
    # programs with and without `tag` and `comp` functions are apart: not every kind of alias has them
    cells.setdefault((kind, ctx, callee[-5:-1] == '.tag' or callee == 'tagf', 'comp' in callee), []).extend(items)
# the arrays, and the expressions with the element, with their types
SRC = [('all', 'h.all()'), ('arr', 'h.arr'), ('paren', '(h.all())'), ('filt', 'h.all().filter(true)'), ('clone', 'h.all().clone()'), ('rev', 'h.arr.reverse()'),
 ('vals', 'h.dict().values()'), ('lit', '[h.value]'), ('hlist', 'h.list(h.value)'), ('flist', 'listf(h.get())'), ('slice', 'h.all()[0..1]'), ('wrap', 'h.wrap().all()'),
 ('mapid', 'h.all().map(it)'), ('fixed', '[h.value, h.value]!'), ('plain', 'plain()')]
BODY = [('it', 'IT', '{}'), ('lit', '[IT]', '[]{}'), ('lit0', '[IT][0]', '{}'), ('hid', 'h.id(IT)', '{}'), ('fid', 'idf(IT)', '{}'), ('fid2', 'idf(h.id(IT))', '{}'),
 ('iff', 'if h.arr.len > 0 { IT } else { h.value }', '{}'), ('or', 'optf(IT) or { h.value }', '{}'), ('wrapv', 'wrapf(IT).value', '{}'), ('wrap', 'wrapf(IT)', 'Holder[{}]'),
 ('paren', '(IT)', '{}'), ('unsafe', 'unsafe { IT }', '{}'), ('outer', 'h.value', '{}')]
PLUS = [('plus', 'IT + IT', '{}'), ('plusv', 'IT + h.value', '{}'), ('vplus', 'h.value + IT', '{}')]
# two floats of one alias have the alias, and so has an alias with an integer literal; an alias with an operator of its own has the type that the operator returns
FLT = PLUS + [('mul', '(IT * IT) - IT', '{}'), ('neg', '-IT', '{}'), ('plus1', 'IT + 1', '{}'), ('1plus', '1 + IT', '{}'), ('plusf', 'IT + 1.5', 'BASE')]
INT = PLUS + [('neg', '-IT', '{}'), ('mul', '(IT * IT) - IT', '{}'), ('bitnot', '~IT', '{}'), ('and', 'IT & h.value', '{}'), ('shl', 'IT << 1', '{}'),
 ('plus1', 'IT + 1', 'BASE'), ('1plus', '1 + IT', 'BASE')]
NUM = {'int': INT, 'alias2': INT, 'mod': INT, 'opint': [(l, e, '{}') for l, e, _ in INT], 'opst': PLUS, 'float': FLT, 'str': PLUS + [('plusx', "IT + 'x'", 'BASE')]}
BASET = {'mod': 'i64', 'float': 'f64', 'str': 'string'}  # what the checker makes of an alias and a literal
# callbacks whose element is not the alias itself; C(..) is the callee
EXTRA = [('hv', '[h].map(C(it.value))[0]', '{}'), ('hget', '[h].map(C(it.get()))[0]', '{}'), ('lists', '[h.all()].map(C(it[0]))[0]', '{}'), ('lists2', '[h.all()].map(C(it))[0]', '[]{}'),
 ('deep', '[h.all()].map(it.map(C(it))[0])[0]', '{}'), ('dicts', "[h.dict()].map(C(it['a']))[0]", '{}'), ('dictv', '[h.dict()].map(it.values().map(C(it))[0])[0]', '{}'),
 ('sorted', 'h.all().sorted(a < b).map(C(it))[0]', '{}'), ('chain', 'h.all().map(idf(it)).map(C(it))[0]', '{}'), ('chainf', 'h.all().filter(C(it) != QQ).map(C(it))[0]', '{}'),
 ('chainr', 'h.all().reverse()[0..1].clone().map(C(it))[0]', '{}'), ('wraps', 'h.all().map(wrapf(it)).map(C(it.value))[0]', '{}'), ('first', 'C(h.all().filter(true)[0])', '{}'),
 ('valuesx', 'C(h.dict().values())', '[]{}'), ('values0', 'C(h.dict().values()[0])', '{}'), ('fixedx', 'C([h.value, h.value]!)', '[2]{}'), ('fixed0', 'C([h.value, h.value]![0])', '{}'),
 ('slicex', 'C(h.all()[0..1])', '[]{}'), ('slicev', 'C(h.all()[0..1][0])', '{}'), ('anyall', "h.all().map(if h.all().any(C(it) == QQ) { 'bad' } else { C(it) })[0]", '{}')]
METHODS = [('map', '{s}.map({c})[0]'), ('filter', "({s}.filter({c} == '{w}').len > 0).str()"), ('any', "{s}.any({c} == '{w}').str()"), ('all', "{s}.all({c} == '{w}').str()"),
 ('count', "({s}.count({c} == '{w}') > 0).str()"), ('nested', "[1].map({s}.map({c})[0])[0]"), ('var', None)]
LIB += "fn plain() []ALIAS { return [VALUE, VALUE] }\n"
SRC = [i for i in SRC if i[0] in ('all', 'mapid', 'fixed', 'lit', 'vals', 'filt', 'clone', 'slice')] + [('mapfid', 'h.all().map(idf(it))'), ('maphid', 'h.all().map(h.id(it))'), ('mapval', '[1].map(h.value)'),
 ('mapget', '[1].map(h.get())'), ('mapif', 'h.all().map(if h.arr.len > 0 { it } else { h.value })'), ('mapfilt', 'h.all().map(it).filter(true)'), ('mapmap', 'h.all().map(it).map(it)'), ('mapclone', 'h.all().map(it).clone()'),
 ('mapfirst', '[h.all()].map(it.first())'), ('mapidx', '[h.all()].map(it[0])'), ('mapcast', '[1].map(VALUE)'), ('mapsum', 'h.all().map(it + it)')]
EXTRA += [('listsany', "[h.all()].any(C(it[0]) == 'W').str()", 'true'), ('dictsany', "[h.dict()].any(C(it['a']) == 'W').str()", 'true'), ('listsf', '[h.all()]!.map(C(it[0]))[0]', '{}'), ('lit2', '[[h.value]].map(C(it[0]))[0]', '{}'),
 ('litwrap', '[h.wrap()].map(C(it.value))[0]', '{}'), ('keysx', 'C(h.dict().keys())', '[]string')]
# bodies with statements: a variable or the variable of a loop between the value and the callback, or the call; `text` is the text of a value
CB = 'return [1].map(C(x))[0]'
STMT = [(n, 'xs := ' + e + '\n\treturn xs.map(C(it))[0]', '{}') for n, e in (('clone', 'h.arr.clone()'), ('cloneall', 'h.all().clone()'), ('filter', 'h.arr.filter(true)'), ('mapit', 'h.arr.map(it)'), ('slice', 'h.arr[0..1]'),
  ('sliceall', 'h.all()[0..1]'), ('values', 'h.dict().values()'), ('lit', '[h.value]'), ('all', 'h.all()'), ('arr', 'h.arr'), ('reverse', 'h.arr.reverse()'), ('repeat', 'h.arr.repeat(2)'), ('hlist', 'h.list(h.value)'))]
STMT += [(n + ' elem', b.replace('xs.map(C(it))[0]', 'C(xs[0])'), w) for n, b, w in STMT] + [(n + ' whole', b.replace('xs.map(C(it))[0]', 'C(xs)'), '[]{}') for n, b, w in STMT]
STMT += [(n, 'x := ' + e + '\n\t' + CB, '{}') for n, e in (('first', 'h.arr.first()'), ('last', 'h.all().last()'), ('field', 'h.value'), ('get', 'h.get()'), ('opt', 'h.opt() or { h.value }'), ('idx', 'h.all()[0]'), ('fid', 'idf(h.value)'), ('dictidx', "h.dict()['a']"))]
STMT += [('pair', 'x, _ := h.pair()\n\t' + CB, '{}'), ('mut', 'mut xs := h.arr.clone()\n\txs << h.value\n\treturn xs.map(C(it))[0]', '{}'), ('mutpop', 'mut xs := h.arr.clone()\n\tx := xs.pop()\n\t' + CB, '{}'),
 ('maplit', "m := {'k': h.value}\n\treturn m.values().map(C(it))[0]", '{}'), ('keys', 'xs := h.dict().keys()\n\treturn xs.map(C(it))[0]', 'string'), ('guard', "if x := h.opt() {\n\t\t" + CB + "\n\t}\n\treturn 'none'", '{}')]
LOOP = [('all', 'x in h.all()'), ('arr', 'x in h.arr'), ('iall', '_, x in h.all()'), ('dict', '_, x in h.dict()'), ('m', '_, x in h.m'), ('clone', 'x in h.arr.clone()'), ('filter', 'x in h.arr.filter(true)'), ('slice', 'x in h.all()[0..1]'),
 ('mapit', 'x in h.arr.map(it)'), ('values', 'x in h.dict().values()'), ('hlist', 'x in h.list(h.value)'), ('lit', 'x in [h.value]')]
STMT += [('for ' + n + s, 'for ' + e + ' {\n\t\t' + c + "\n\t}\n\treturn 'none'", '{}') for n, e in LOOP for s, c in (('', CB), (' direct', 'return C(x)'))]
STMT += [('for var', "xs := h.arr.clone()\n\tfor x in xs {\n\t\t" + CB + "\n\t}\n\treturn 'none'", '{}'), ('for lists', "for xs in [h.all()] {\n\t\treturn xs.map(C(it))[0]\n\t}\n\treturn 'none'", '{}')]
TEXT = [('text ' + n, 'xs := ' + e + "\n\treturn '${xs}'", '=[id]') for n, e in (('clone', 'h.arr[0..1].clone()'), ('all', 'h.all()[0..1]'), ('mapit', 'h.arr[0..1].map(it)'), ('filter', 'h.arr[0..1].filter(true)'))]
TEXT += [('text for ' + n, 'for ' + e + " {\n\t\treturn '${x}'\n\t}\n\treturn 'none'", '=id') for n, e in LOOP]
TEXT += [('text ' + n, 'x := ' + e + "\n\treturn '${x}'", '=id') for n, e in (('first', 'h.arr.first()'), ('field', 'h.value'), ('idx', 'h.all()[0]'))]
# the key of a map loop in generic code (v11); only kinds that can be a key
KEY = "mut m := map[T]string{}\n\tm[h.value] = 'a'\n\t"
def keys(loop, body): return KEY + loop + ' {\n\t\t' + body + "\n\t}\n\treturn 'none'"
KEYS = [('key', keys('for x, _ in m', CB), '{}'), ('key direct', keys('for x, _ in m', 'return C(x)'), '{}'), ('key used value', keys('for x, y in m', "if y == 'b' {\n\t\t\treturn y\n\t\t}\n\t\treturn C(x)"), '{}'),
 ('key of keys()', keys('for x in m.keys()', CB), '{}'), ('key mapped', KEY + 'return m.keys().map(C(it))[0]', '{}'), ('key copied', keys('for y, _ in m', 'x := y\n\t\t' + CB), '{}'),
 ('key in a list', keys('for x, _ in m', 'return C([x])'), '[]{}'), ('key as it', keys('for x, _ in m', 'return [x].map(C(it))[0]'), '{}'), ('key through a call', keys('for x, _ in m', 'return C(idf(x))'), '{}'),
 ('key in a loop', keys('for x, _ in m', "for y in [1] {\n\t\t\treturn [y].map(C(x))[0]\n\t\t}"), '{}'),
 ('key and value', "mut m := map[T]T{}\n\tm[h.value] = h.value\n\tfor x, y in m {\n\t\treturn [y].map(C(x))[0]\n\t}\n\treturn 'none'", '{}'),
 ('value beside a key', "mut m := map[T]T{}\n\tm[h.value] = h.value\n\tfor y, x in m {\n\t\treturn [y].map(C(x))[0]\n\t}\n\treturn 'none'", '{}')]
for kind in ('int', 'alias2', 'mod', 'enum', 'str', 'opint', 'strid', 'float'):
    for ctx in ('gfn', 'method'):
        if kind == 'strid': add(kind, ctx, '', [('text for key', keys('for x, _ in m', "return '${x}'"), '=id', 0)], 's'); continue
        for callee in ('one', 'h.names'):
            for l, e, w in KEYS: add(kind, ctx, '', [(f'{callee} {l} stmt', re.sub(r'\bC\(', callee + '(', e), '=' + w.replace('{}', KINDS[kind][2]), 0)], 's')
            for l, e, w in NUM.get(kind, []): add(kind, ctx, '', [(f'{callee} key {l} stmt', keys('for x, _ in m', 'return ' + callee + '(' + e.replace('IT', 'x') + ')'), '=' + w.replace('{}', KINDS[kind][2]).replace('BASE', BASET.get(kind, 'int')), 0)], 's')
def cell(kind, ctx, callee, sl, src, bl, body, typ, ml, method, lam):
    want = typ.replace('{}', KINDS[kind][2]).replace('BASE', BASET.get(kind, 'int')); c = callee + '(' + body.replace('IT', 'v' if lam else 'it') + ')'
    if lam: c = '|v| ' + c + ('' if ml == 'map' else " == '" + want + "'")
    e = method.replace('{s}', src).replace("{c} == '{w}'", c) if lam and ml != 'map' else method.replace('{s}', src).replace('{c}', c).replace('{w}', want)
    if kind == 'fnk' and ('.filter(' in e or 'filt' in sl): return
    add(kind, ctx, '', [(f'{callee} {sl} {bl} {ml}' + (' lambda' if lam else ''), e, '=' + (want if ml in ('map', 'nested') else 'true'), 0)], False)
for kind in ('int', 'alias2', 'mod', 'struct', 'array', 'arrid', 'gsid', 'gstruct', 'fixed', 'sum', 'enum', 'fnk', 'opint', 'str', 'float', 'opst', 'strid'):
    small = kind in ('opint', 'str', 'float', 'opst'); nums = NUM.get(kind, []); alias = KINDS[kind][2]
    for ctx in ('main', 'gfn', 'method'):
        if ctx == 'method' and kind != 'int': continue
        if kind == 'strid':
            for l, e, w in TEXT: add(kind, ctx, '', [(l, e, w, 0)], 's')
            continue
        for callee in ('one', 'h.names'):
            for l, e, w in nums:
                w = '=' + w.replace('{}', alias).replace('BASE', BASET.get(kind, 'int'))
                add(kind, ctx, callee, [('no callback ' + l, e.replace('IT', 'h.value'), w, 0), ('no callback get ' + l, e.replace('IT', 'h.get()'), w, 0)], False)
            if not small:
                for l, e, w in EXTRA:
                    if l == 'sorted' and kind not in ('int', 'alias2', 'mod') or kind == 'fnk' and '.filter(' in e: continue
                    add(kind, ctx, '', [(f'{callee} {l} extra', re.sub(r'\bC\(', callee + '(', e).replace('QQ', "'x'").replace("'W'", "'" + alias + "'"), '=' + w.replace('{}', alias), 0)], False)
                for l, e, w in STMT if kind in ('int', 'alias2', 'arrid', 'gsid', 'gstruct', 'fixed', 'fnk') else []:
                    if kind == 'fnk' and '.filter(' in e: continue
                    add(kind, ctx, '', [(f'{callee} {l} stmt', re.sub(r'\bC\(', callee + '(', e), '=' + w.replace('{}', alias), 0)], 's')
            for ml, method in METHODS:
                if ml not in ('map', 'any', 'filter', 'nested'): continue
                for sl, src in SRC:
                    if small and sl not in ('all', 'mapid', 'mapfid', 'fixed') or sl == 'mapsum' and kind not in ('int', 'alias2', 'float') or ml == 'nested' and sl not in ('all', 'mapid', 'lit'): continue
                    cell(kind, ctx, callee, sl, src, 'it', 'IT', '{}', ml, method, False)
                if ml in ('map', 'any'):
                    for bl, body, typ in nums: cell(kind, ctx, callee, 'all', 'h.all()', bl, body, typ, ml, method, False)
batches = [(k[0], k[1], v[a:a + 50]) for k, v in cells.items() for a in range(0, len(v), 50)]
turn = {}; order = []
for b in batches: turn[b[0]] = turn.get(b[0], 0) + 1; order.append(turn[b[0]])
batches = [b for _, b in sorted(zip(order, batches), key=lambda x: x[0])]  # the kinds take turns
for b in batches:
    for w, c in (('base', BASE), ('new', NEW)): work.put((w, c) + b)
print('batches', len(batches), 'cells', sum(len(b[2]) for b in batches), flush=True)
def worker():
    while True:
        j = work.get()
        try: solve(*j)
        except Exception as x: print('HARNESS', x)
        finally: work.task_done()
for _ in range(os.cpu_count() or 4): threading.Thread(target=worker, daemon=True).start()
work.join()

def ok(r, want): return r == want.lstrip('=')
cls = {}
with open(RES + '/callbacks.tsv', 'w') as f:
    for k in sorted(results, key=str):
        kind, ctx, label, callee, expr, want, var = k
        b, n = results[k].get('base', '-'), results[k].get('new', '-')
        be, ne = b.startswith('ERR'), n.startswith('ERR')
        if 'NOT-RUN' in (b, n): c = 'NOT-RUN'
        elif ok(b, want) and ok(n, want): c = 'right'
        elif ok(n, want): c = 'FIXED' if not be else 'FIXED-compile'
        elif ok(b, want): c = 'REGRESSED'
        elif be and ne: c = 'both-error'
        elif b == n: c = 'both-same-wrong'
        elif ne: c = 'COMPILES-NO-MORE'
        elif be: c = 'compiles-now-other-name'
        else: c = 'CHANGED'
        cls.setdefault(c, []).append(k)
        f.write('\t'.join([c, kind, ctx, callee, 'stmt' if var == 's' else 'var' if var else 'direct', label, re.sub(r'\s*\n\s*', '; ', expr), want.lstrip('='), b, n]) + '\n')
print('runs', runs[0], 'cells', len(results))
for c in sorted(cls): print(f'{len(cls[c]):6} {c}')
