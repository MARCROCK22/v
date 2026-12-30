type Value = int | string

fn text(mut v ?Value) string {
	if v != none {
		match v {
			int { return 'int ${v}' }
			string { return 'string ${v}' }
		}
	}
	return 'none'
}

fn main() {
	mut v := ?Value(Value(7))
	println(text(mut v))
	mut w := ?Value(Value('x'))
	println(text(mut w))
}
