type Number = f64 | int
type Value = Number | string

fn text(v ?Value) string {
	if v != none {
		if v is Number {
			if v is int {
				return 'int ${v}'
			}
			return 'number'
		}
		if v is string {
			return 'string ${v}'
		}
	}
	return 'none'
}

fn main() {
	println(text(Value(Number(3))))
	println(text(Value(Number(1.5))))
	println(text(Value('x')))
	println(text(none))
}
