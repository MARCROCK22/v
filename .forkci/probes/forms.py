SHAPE = '''@[has_globals]
module shape

pub const sides = [3, 4]
pub const size = 5
pub const name = 'shp'
pub const origin = Point{x: 7, y: 8}
pub const table = {'a': 1, 'b': 2}

pub struct Point {
pub mut:
	x int
	y int
}
pub fn (p Point) sum() int { return p.x + p.y }
pub fn Point.new(x int) Point { return Point{x: x, y: 1} }
pub enum Color { red green blue }
pub type Sum = int | string | Point
pub type Num = int
pub interface Summer { sum() int }
pub struct Gen[T] {
pub:
	v T
}
pub fn make(n int) Point { return Point{x: n, y: n} }
pub fn try(n int) !int { if n < 0 { return error('neg') } return n }
pub fn opt(n int) ?int { if n < 0 { return none } return n }
pub fn id[T](x T) T { return x }
pub fn apply(f fn (int) Point, n int) Point { return f(n) }
pub __global counter = 10
pub __global pt = Point{x: 1, y: 2}
pub __global arr = [1, 2, 3]
'''
FORMS = {
 'const_arg': 'println(cnt(shape.sides))',
 'const_len': 'println(shape.sides.len)',
 'const_index': 'println(shape.sides[1])',
 'const_int': 'println(shape.size + 1)',
 'const_struct_field': 'println(shape.origin.x)',
 'const_method': 'println(shape.origin.sum())',
 'const_map': "println(shape.table['b'])",
 'const_slice': 'println(shape.sides[..1])',
 'const_in': 'println(3 in shape.sides)',
 'const_for': 'mut s := 0\n\tfor x in shape.sides { s += x }\n\tprintln(s)',
 'const_for_map': 'mut s := 0\n\tfor _, x in shape.table { s += x }\n\tprintln(s)',
 'const_map_method': 'println(shape.sides.map(it * shape.size))',
 'const_interp': "println('${shape.size:3} ${shape.name} ${shape.origin.x}')",
 'const_match': "x := 5\n\tr := match x { shape.size { 'eq' } else { 'ne' } }\n\tprintln(r)",
 'const_if': "println(if shape.size == 5 { shape.name } else { 'no' })",
 'const_ref': 'p := &shape.origin\n\tprintln(p.x)',
 'const_struct_init': 'println(shape.Point{x: shape.size, y: 1}.sum())',
 'const_update': 'q := shape.Point{...shape.origin, y: 1}\n\tprintln(q.sum())',
 'const_array_init': 'a := []int{len: shape.size, init: shape.size}\n\tprintln(a)',
 'const_map_lit': 'm := {shape.name: shape.size}\n\tprintln(m)',
 'const_range': 'mut s := 0\n\tfor i in 0 .. shape.size { s += i }\n\tprintln(s)',
 'const_cast': 'println(f64(shape.size))',
 'const_or': 'println(shape.table[shape.name] or { shape.size })',
 'const_const': 'println(own)',
 'const_static': 'println(shape.size.str())',
 'const_str_method': 'println(shape.name.to_upper())',
 'const_multi_ret': 'a, b := two()\n\tprintln(a + b)',
 'const_spawn': 't := spawn cnt(shape.sides)\n\tprintln(t.wait())',
 'const_defer': 'defer { println(shape.size) }\n\tprintln(1)',
 'const_closure': 'f := fn () int { return shape.size }\n\tprintln(f())',
 'const_lambda': 'println(shape.sides.filter(it > shape.size - 2))',
 'const_sort': 'mut a := shape.sides.clone()\n\ta.sort(b < a)\n\tprintln(a)',
 'const_assert': 'assert shape.size == 5\n\tprintln(1)',
 'const_sizeof': 'println(sizeof(shape.Point))',
 'const_typeof': 'println(typeof(shape.sides).name)',
 'typeof_type': 'println(typeof[shape.Point]().name)',
 'const_dump': 'x := dump(shape.size)\n\tprintln(x)',
 'const_isref': 'println(isreftype(shape.Point))',
 'const_append': 'mut a := [1]\n\ta << shape.sides\n\tprintln(a)',
 'const_enum_key': 'println(shape.Color.green)',
 'enum_int': 'println(int(shape.Color.blue))',
 'enum_from': "println(shape.Color.from('green')!)",
 'enum_match': "c := shape.Color.red\n\tprintln(match c { .red { 1 } else { 2 } })",
 'enum_eq': 'c := shape.Color.red\n\tprintln(c == shape.Color.red)',
 'enum_cast': 'println(unsafe { shape.Color(1) })',
 'fn_call': 'println(shape.make(2).x)',
 'fn_value': 'f := shape.make\n\tprintln(f(3).x)',
 'fn_value_arg': 'println(shape.apply(shape.make, 4).x)',
 'fn_try': 'println(shape.try(4)!)',
 'fn_or': 'println(shape.try(-4) or { shape.size })',
 'fn_ifguard': 'if x := shape.opt(3) { println(x) }',
 'fn_ifguard_else': 'if x := shape.opt(-3) { println(x) } else { println(shape.size) }',
 'fn_generic': 'println(shape.id[int](6))',
 'fn_generic_infer': "println(shape.id('s'))",
 'fn_generic_type': 'println(shape.id[shape.Point](shape.origin).x)',
 'fn_spawn': 't := spawn shape.make(3)\n\tprintln(t.wait().x)',
 'static_call': 'println(shape.Point.new(5).x)',
 'static_value': 'f := shape.Point.new\n\tprintln(f(5).x)',
 'method_value': 'f := shape.Point.sum\n\tprintln(f(shape.origin))',
 'method_bound': 'f := shape.origin.sum\n\tprintln(f())',
 'struct_init': 'println(shape.Point{x: 9}.x)',
 'struct_ref': 'p := &shape.Point{x: 9}\n\tprintln(p.x)',
 'struct_arr': 'a := []shape.Point{len: 2}\n\tprintln(a.len)',
 'struct_map': "a := map[string]shape.Point{}\n\tprintln(a.len)",
 'gen_struct': 'g := shape.Gen[int]{v: 3}\n\tprintln(g.v)',
 'sum_is': 's := shape.Sum(3)\n\tprintln(s is int)',
 'sum_is_mod': 's := shape.Sum(shape.origin)\n\tif s is shape.Point { println(s.x) }',
 'sum_as': 's := shape.Sum(shape.origin)\n\tprintln((s as shape.Point).x)',
 'sum_match': 's := shape.Sum(shape.origin)\n\tmatch s { shape.Point { println(s.x) } else { println(0) } }',
 'alias_cast': 'println(int(shape.Num(4)))',
 'iface': 'i := shape.Summer(shape.origin)\n\tprintln(i.sum())',
 'iface_is': 'i := shape.Summer(shape.origin)\n\tprintln(i is shape.Point)',
 'glob_read': 'println(shape.counter)',
 'glob_inc': 'shape.counter++\n\tprintln(shape.counter)',
 'glob_assign': 'shape.counter = 3\n\tprintln(shape.counter)',
 'glob_op': 'shape.counter += 3\n\tprintln(shape.counter)',
 'glob_field': 'shape.pt.x = 5\n\tprintln(shape.pt.x)',
 'glob_arr': 'shape.arr[0] = 5\n\tprintln(shape.arr)',
 'glob_append': 'shape.arr << 5\n\tprintln(shape.arr)',
 'glob_for_mut': 'for mut x in shape.arr { x *= 2 }\n\tprintln(shape.arr)',
 'glob_ref': 'mut p := &shape.counter\n\tunsafe { *p = 4 }\n\tprintln(shape.counter)',
 'glob_unsafe': 'unsafe { shape.counter = 6 }\n\tprintln(shape.counter)',
 'glob_multi': 'mut z := 0\n\tshape.counter, z = 3, 4\n\tprintln(shape.counter + z)',
 'glob_method': 'println(shape.pt.sum())',
 'glob_paren': '(shape.counter)++\n\tprintln(shape.counter)',
 'field_default': 'println(Def{}.p.x + Def{}.n)',
 'param_type': 'println(takes(shape.origin))',
 'ct_for': '$for f in shape.Point.fields { println(f.name) }',
 'generic_body': 'println(gbody(3))',
 'generic_body2': "println(gbody('s'))",
 'method_body': 'println(Def{}.meth())',
}
HEAD = '''module sites

import a.shape

struct Def {
	p shape.Point = shape.origin
	n int = shape.size
}

const own = shape.size * 2

fn (d Def) meth() int { return shape.size + d.n }
fn cnt(a []int) int { return a.len }
fn two() (int, int) { return shape.size, shape.origin.x }
fn bump(mut a []int) { a << 9 }
fn takes(p shape.Point) int { return p.x }
fn gbody[T](v T) string { f := shape.Point.new
	return '${v} ${shape.size} ${shape.sides[0]} ${f(3).x} ${shape.Color.blue} ${shape.origin.sum()} ${shape.make(1).x}' }

pub fn run() ! {
	_ = Def{}
	_ = own
	@@
}
'''
INFO = '''
struct Info {
mut:
	size    int = 77
	sides   []int = [70, 71, 72]
	origin  Inner
	counter int = 78
	arr     []int = [79]
	name    string = 'WRONG'
	pt      Inner
}
struct Inner {
mut:
	x int = 80
}
fn (i Info) make(n int) Inner { return Inner{x: 1000 + n} }
'''
NAMES = {
 'fn': "module sites\n\nfn shape() int { return 1 }\npub fn local() int { f := shape\n\treturn shape() + f() }\n",
 'fnst': "module sites\n"+INFO+"\nfn shape() Info { return Info{} }\npub fn local() int { f := shape\n\treturn shape().size + f().size }\n",
 'const': "module sites\n"+INFO+"\nconst shape = Info{}\npub fn local() int { return shape.size + shape.make(2).x }\n",
 'cint': "module sites\n\nconst shape = 44\npub fn local() int { return shape + 1 }\n",
}
MAIN = "module main\n\nimport a.sites\n\nfn main() {\n\tsites.run()!\n\tprintln(sites.local())\n}\n"
import re
def proj(form, kind, ctl):
    names = NAMES[kind]
    if ctl: names = re.sub(r'\bshape\b','shapx',names)
    return {'a/shape/shape.v':SHAPE,'a/sites/sites.v':HEAD.replace('@@',form),'a/sites/names.v':names,'main.v':MAIN}
def cases():
    return {f'{k}__{n}':{'files':proj(f,k,False),'control':proj(f,k,True)} for k in NAMES for n,f in FORMS.items()}
