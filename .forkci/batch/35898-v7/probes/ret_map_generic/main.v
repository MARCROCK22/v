import other
import value { Box, Value }

fn f[T]() map[string]Value {
	return map[string]Value{}
}

fn main() {
	_ := other.oname('x')
	_ := Box[int]{}
	_ := Value(1)
	println('${value.name(f[int]()['x'])}')
	mut m := f[int]()
	m['a'] = 's'
	println('${value.name(m['a'])} ${value.name(m['z'])}')
}
