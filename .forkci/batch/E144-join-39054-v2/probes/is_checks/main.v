type Value = int | string

fn a(v ?Value) string {
	if v != none {
		if v is int {
			return 'int ${v}'
		} else {
			return 'other ${v}'
		}
	}
	return 'none'
}

fn b(v ?Value) string {
	if v != none && v is int {
		return 'int ${v}'
	}
	return 'no int'
}

fn c(v ?Value) string {
	if v == none {
		return 'none'
	}
	if v is string {
		return 'string ${v}'
	}
	return 'no string'
}

fn main() {
	println(a(Value(1)))
	println(b(Value(2)))
	println(b(Value('x')))
	println(c(Value('y')))
	println(c(Value(3)))
	println(c(none))
}
