import other
import value { Box, Value }

fn main() {
	_ := other.oname('x')
	_ := Box[int]{}
	_ := Value(1)
	a := []Box[Value]{len: 1, init: Box[Value]{v: Value{}}}
	println('${value.name(a[0].v)} ${a[0].n}')
	mut m := map[string]Box[Value]{}
	m['a'] = Box[Value]{v: 'q'}
	println('${value.name(m['a'].v)} ${m['a'].n}')
}
