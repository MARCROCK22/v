# All forms and kinds of clash of issue 35891. SHAPE is the module a.shape, sites.v imports it, names.v declares `shape`.
import re, os
_d = os.path.dirname(os.path.abspath(__file__))
_n = {}; exec(open(os.path.join(_d, 'forms.py'), encoding='utf8').read(), _n)
SHAPE = _n['SHAPE'] + "pub __global sm = Sum(3)\npub __global on = true\npub struct Outer {\npub mut:\n\tinner Point\n\tn int = 6\n}\npub __global outer = Outer{inner: Point{x: 4, y: 5}}\n"
FORMS = dict(_n['FORMS'])
FORMS.update({
 'g_infer': 'x := shape.counter\n\tprintln(x + 1)',
 'g_interp': "println('${shape.counter} ${shape.pt.x} ${shape.arr[1]} ${shape.pt} ${shape.arr}')",
 'g_str': 'println(shape.counter.str())',
 'g_list': 'println([shape.counter, 2])',
 'g_cmp': 'println(shape.counter == 10 && shape.counter < 11)',
 'g_if': "println(if shape.on { shape.counter } else { 0 })",
 'g_ifval': 'x := if 1 == 1 { shape.counter } else { 0 }\n\tprintln(x)',
 'g_match': "println(match shape.counter { 10 { 'ten' } else { 'other' } })",
 'g_closure': 'f := fn () int { return shape.counter }\n\tprintln(f())',
 'g_map': 'println(shape.arr.map(it + shape.counter))',
 'g_filter': 'println(shape.arr.filter(it < shape.counter - 8))',
 'g_sort': 'shape.arr.sort(b < a)\n\tprintln(shape.arr)',
 'g_len': 'println(shape.arr.len)',
 'g_first': 'println(shape.arr.first())',
 'g_spawn': 't := spawn shape.pt.sum()\n\tprintln(t.wait())',
 'g_arg': 'println(shape.id(shape.counter))',
 'g_typeof': 'println(typeof(shape.counter).name)',
 'g_sizeof': 'println(sizeof(shape.counter))',
 'g_dump': 'x := dump(shape.counter)\n\tprintln(x)',
 'g_copy': 'p := shape.pt\n\tprintln(p.sum())',
 'g_copy_mut': 'mut p := shape.pt\n\tp.x = 40\n\tprintln(p.sum() + shape.pt.x)',
 'g_nested': 'println(shape.outer.inner.x)',
 'g_nested_method': 'println(shape.outer.inner.sum())',
 'g_nested_set': 'shape.outer.inner.x = 8\n\tprintln(shape.outer.inner.x + shape.outer.n)',
 'g_sum_is': 'println(shape.sm is int)',
 'g_sum_match': "println(match shape.sm { int { 'int' } else { 'other' } })",
 'g_sum_as': 'println(shape.sm as int)',
 'g_println': 'println(shape.pt)',
 'g_neg': 'println(-shape.counter)',
 'g_not': 'println(!shape.on)',
 'g_index': 'println([5, 6, 7][shape.arr[0] % 3])',
 'g_range': 'mut s := 0\n\tfor i in 0 .. shape.counter { s += i }\n\tprintln(s)',
 'g_slice': 'println(shape.arr[1..])',
 'g_in': 'println(shape.counter in [10])',
 'g_ret': 'println(ret_counter())',
 'g_default': 'println(GDef{}.n)',
 'g_generic': "println(gglob(3))\n\tprintln(gglob('s'))",
 'g_lit': 'println(shape.Point{x: shape.counter, y: shape.pt.y}.sum())',
 'g_assign_field': 'mut d := Def{}\n\td.p = shape.pt\n\tprintln(d.p.x)',
 'g_deref': 'p := &shape.pt\n\tprintln(p.sum())',
 'g_mut_method': 'shape.arr.clear()\n\tprintln(shape.arr.len)',
 'c_str': "println('${shape.sides} ${shape.table} ${shape.origin}')",
 'c_infer': 'x := shape.size\n\tprintln(x + 1)',
 'c_ifval': 'x := if 1 == 1 { shape.origin } else { shape.Point{} }\n\tprintln(x.sum())',
 'c_name_len': 'println(shape.name.len)',
 'c_name_idx': 'println(shape.name[0])',
 'c_name_cmp': "println(shape.name == 'shp')",
 'c_name_add': "println(shape.name + 'x')",
})
# Rejected without a clash too: these change a global of another module.
for _f in ('g_sort', 'g_sizeof', 'g_mut_method'): del FORMS[_f]
del FORMS['ct_for']; FORMS['ct_for'] = _n['FORMS']['ct_for']
HEAD = _n['HEAD'].replace('pub fn run() !', "fn ret_counter() int { return shape.counter }\nstruct GDef { n int = shape.counter }\nfn gglob[T](v T) string { x := shape.counter\n\tp := shape.pt\n\treturn '${v} ${x} ${shape.counter} ${shape.counter + 1} ${shape.pt.sum()} ${p.sum()} ${shape.arr} ${shape.outer.inner.sum()} ${shape.arr.map(it + 1)} ${shape.sides} ${shape.name} ${shape.on}' }\n\npub fn run() !").replace('struct Def {\n', 'struct Def {\nmut:\n')
WRONG = "\tsize string = 'W'\n\tsides map[string]int = {'q': 1}\n\torigin f64 = 1.5\n\ttable int = 3\n\tcounter bool = true\n\tarr string = 'W'\n\tpt []string = ['W']\n\tname int = 99\n\tsm f64 = 2.5\n\ton string = 'W'\n\touter int = 5\n\tmake int = 4\n\tapply f64 = 0.5\n\ttry bool = true\n\tid string = 'W'\n"
M = 'module sites\n\n'
NAMES = dict(_n['NAMES'])
NAMES.update({
 'wrong': M + 'struct Info {\n' + WRONG + '}\nconst shape = Info{}\npub fn local() string { return shape.size }\n',
 'embed': M + 'struct Base {\n' + WRONG + '}\nstruct Info {\n\tBase\n}\nconst shape = Info{}\npub fn local() string { return shape.size }\n',
 'ref': M + 'struct Info {\n' + WRONG + '}\nconst shape = &Info{}\npub fn local() string { return shape.size }\n',
 'generic': M + 'struct Info[T] {\n\tcounter T\n\tsize T\n\tpt []T\n\torigin T\n}\nconst shape = Info[string]{counter: \'W\'}\npub fn local() string { return shape.counter }\n',
 'array': M + 'const shape = [7, 8]\npub fn local() int { return shape.len + shape[0] }\n',
 'fixed': M + 'const shape = [7, 8]!\npub fn local() int { return shape.len + shape[0] }\n',
 'string': M + "const shape = 'abc'\npub fn local() int { return shape.len }\n",
 'map': M + "const shape = {'q': 1}\npub fn local() int { return shape.len + shape['q'] }\n",
 'sum': M + "type Any = int | string\nconst shape = Any(3)\npub fn local() string { return shape.str() }\n",
 'iface': M + 'interface Thing { size int counter string }\nstruct Info { size int = 77\n counter string }\nconst shape = Thing(Info{})\npub fn local() int { return shape.size }\n',
 'fnval': M + 'fn plus(n int) int { return n + 1 }\nconst shape = plus\npub fn local() int { return shape(3) }\n',
 'enum': M + 'enum Shade { size counter }\nconst shape = Shade.counter\npub fn local() string { return shape.str() }\n',
 'fngen': M + 'fn shape[T](v T) T { return v }\npub fn local() int { return shape(3) + shape[int](4) }\n',
})
GLOBAL = NAMES['const'].replace('const shape = Info{}', '__global shape = Info{}')
MAIN = _n['MAIN']
KNOWN = ()
def batch_sites(skip=()):
    out = HEAD[:HEAD.index('pub fn run()')]; calls = ''
    for k, f in FORMS.items():
        if k in skip: continue
        out += f"fn form_{k}() ! {{\n\t{f}\n}}\n"; calls += f"\tprint('{k}: ')\n\tform_{k}()!\n"
    return out + 'pub fn run() ! {\n' + calls + '}\n'
def single_sites(f): return HEAD.replace('@@', FORMS[f])
def project(sites, names, ctl):
    return {'v.mod': "Module { name: 'repro' }\n", 'a/shape/shape.v': SHAPE, 'a/sites/sites.v': sites,
            'a/sites/names.v': re.sub(r'\bshape\b', 'shapx', names) if ctl else names, 'main.v': MAIN}
