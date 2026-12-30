import other
import value { Value }

fn main() {
	a := []Value{len: 2, init: Value{}}
	m := map[string]Value{}
	println('${value.name(Value{})} ${value.name(a[1])} ${value.name(m['x'])} ${other.oname(other.Value{})}')
}
