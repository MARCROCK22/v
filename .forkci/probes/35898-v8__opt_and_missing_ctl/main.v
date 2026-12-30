import other
import value { Item, Value }

fn f[T]() map[string]Item {
	return map[string]Item{}
}

fn opt(v ?Value) string {
	x := v or { return 'none' }
	return value.name(x)
}

fn main() {
	other.touch()
	m := f[int]()
	println('${f[int]()['x'].n} ${m['z'].n}')
	mut a := map[string]?Value{}
	a['b'] = none
	a['a'] = Value(1)
	mut p := []?Value{len: 2}
	p[1] = Value('s')
	mut q := [2]?Value{}
	q[1] = Value(1)
	println('${opt(a['b'])} ${opt(a['a'])} ${opt(p[0])} ${opt(p[1])} ${opt(q[0])} ${opt(q[1])}')
}
