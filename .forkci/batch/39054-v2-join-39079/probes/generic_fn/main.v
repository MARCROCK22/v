type Value = int | string

fn text[T](v ?Value, x T) string {
	if v != none {
		match v {
			int { return 'int ${v} ${x}' }
			string { return 'string ${v} ${x}' }
		}
	}
	return 'none ${x}'
}

fn main() {
	println(text(Value(7), 'a'))
	println(text(Value('b'), 1))
	println(text(?Value(none), true))
}
