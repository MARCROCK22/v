type Value = f64 | int | string

fn main() {
	v := ?Value(Value(7))
	if v != none {
		if v is int {
			println('[${v:03}]')
			println('[${v:5}]')
			println('[${v:x}]')
			println('[${v + 1}]')
			println('${v} and ${v}')
		}
	}
	f := ?Value(Value(1.5))
	if f != none {
		if f is f64 {
			println('[${f:.2f}]')
		}
	}
	s := ?Value(Value('ab'))
	if s != none {
		if s is string {
			println('[${s:5}]')
			println('[${s.len}]')
		}
	}
}
