import other
import value { Box, Value }

fn main() {
	_ := other.oname('x')
	_ := Box[int]{}
	_ := Value(1)
	mut m := map[string]?Value{}
	m['a'] = Value(1)
	if x := m['a'] {
		println(value.name(x))
	}
	mut p := []?Value{len: 1}
	p[0] = Value('s')
	if y := p[0] {
		println(value.name(y))
	}
}
