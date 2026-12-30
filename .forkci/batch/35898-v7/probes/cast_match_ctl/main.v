import other
import value { Box, Value }

fn main() {
	_ := other.oname('x')
	_ := Box[int]{}
	_ := Value(1)
	for k in 0 .. 2 {
		b := match k {
			0 { Value('x') }
			else { Value(1) }
		}
		println('${b is int} ${value.name(b)}')
	}
}
