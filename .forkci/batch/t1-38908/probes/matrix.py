#!/usr/bin/env python3
# matrix.py <base compiler> <new compiler> <result dir> <work dir> <minutes>
# Which instance does callee(E) call? For each alias kind, context, callee and argument expression E, with both
# compilers. A batch that does not compile is split, so that one bad expression does not hide the others.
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
    out = '\th := mkh()\n\t_ = h\n' + ''.join(l for v, l in SETS if re.search(r'(?<![\w.])' + v + r'[.(]', text))
    return out.replace('ALIAS', alias).replace('VALUE', value)
COMP = [('A', '{}'), ('AA', '[]{}'), ('OA', '?{}'), ('MA', 'map[string]{}'), ('PA', '&{}')]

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
        body = f'\tx := {e}\n\treturn {callee}(x)\n' if var else f'\treturn {callee}({e})\n'
        tail = " or { 'none' }" if ret != 'string' else ''
        if ctx == 'main':
            src += f'fn t{k}() {ret} {{\n' + mainset(callee + '(' + expr, alias, value) + body + '}\n'
            calls.append(f't{k}(){tail}')
        elif ctx == 'method':
            src += f'fn (h Holder[T]) t{k}() {ret} {{\n' + body + '}\n'
            calls.append(f'mkh().t{k}(){tail}')
        elif ctx == 'gfn':
            src += f'fn t{k}[T](h Holder[T]) {ret} {{\n' + body + '}\n'
            calls.append(f't{k}(mkh()){tail}')
        elif ctx == 'closure':
            cap = ', g' if re.search(r'(?<![\w.])g[.(]', callee + '(' + expr) else ''
            src += f'fn t{k}() {ret} {{\n' + mainset(callee + '(' + expr, alias, value) + f'\tf := fn [h{cap}] () {ret} {{\n' + body + '\t}\n\treturn f()' + ('?' if ret[0] == '?' else '!' if ret[0] == '!' else '') + '\n}\n'
            calls.append(f't{k}(){tail}')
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
def solve(which, comp, kind, ctx, items):
    if time.time() > DEADLINE:
        with lock:
            for i in items: results.setdefault((kind, ctx) + i, {})[which] = 'NOT-RUN'
        return
    rc, out, err = run(comp, program(kind, ctx, items))
    got = dict(l.split('|', 1) for l in out.split('\n') if '|' in l)
    if rc == 0 and len(got) == len(items):
        with lock:
            for k, i in enumerate(items): results.setdefault((kind, ctx) + i, {})[which] = got[str(k)]
        return
    if len(items) == 1:
        e = [l for l in err.split('\n') if 'error' in l and 'could not be used' not in l and 'C compilation error' not in l] or err.split('\n')[:1]
        with lock: results.setdefault((kind, ctx) + items[0], {})[which] = f'ERR rc={rc} ' + e[0].strip()[:170]
        return
    n = max(1, (len(items) + 3) // 4)
    for a in range(0, len(items), n): work.put((which, comp, kind, ctx, items[a:a + n]))

work = queue.LifoQueue()
def add(kind, ctx, callee, es, var):
    alias = KINDS[kind][2]
    items = [(l, callee, e, w if w.startswith('=') else w.replace('{}', alias), var) for l, e, w, m in es if ctx in ('main', 'closure') or not m]
    if ctx == 'closure': items = [i for i in items if 'o.' not in i[2][:2] and 'n.h' not in i[2] and i[2] not in ('ig.get()', 'cb()', 'p.v')]
    if items:
        for w, c in (('base', BASE), ('new', NEW)): work.put((w, c, kind, ctx, items))
for kind, (decl, value, alias, pat, patw, tag) in KINDS.items():
    full = kind in ('int', 'alias2', 'struct', 'mod')
    for ctx in (['main', 'method', 'gfn', 'closure'] if kind == 'int' else ['main', 'method', 'gfn'] if full else ['main', 'method']):
        hv = ctx in ('main', 'closure')
        for callee in ['one', 'h.names'] + (['g.names', 'p.names'] if hv and full and ctx == 'main' else []):
            add(kind, ctx, callee, E, False)
            if callee == 'one' or kind in ('int', 'alias2'): add(kind, ctx, callee, E, True)
        if tag:
            for callee in ('tagf', 'h.tagm'):
                add(kind, ctx, callee, [(l, e, '=tag', m) for l, e, w, m in E if w == '{}'], False)
        if pat:
            for n, shape in COMP:
                sel = [(l, e, '=' + patw, m) for l, e, w, m in E if w == shape]
                if n == 'A' and kind in ('int', 'alias2', 'struct', 'mod'): continue
                for callee in (f'comp{n}', f'h.comp{n}'):
                    add(kind, ctx, callee, sel, False)
                    if callee[0] == 'c': add(kind, ctx, callee, sel, True)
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
with open(RES + '/matrix.tsv', 'w') as f:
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
        f.write('\t'.join([c, kind, ctx, callee, 'var' if var else 'direct', label, expr, want.lstrip('='), b, n]) + '\n')
print('runs', runs[0], 'cells', len(results))
for c in sorted(cls): print(f'{len(cls[c]):6} {c}')
