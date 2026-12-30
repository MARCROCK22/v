type Value = int | string

fn text(v ?Value) string {
	if v == none {
		return 'none'
	}
	match v {
		int { return 'int ${v}' }
		string { return 'string ${v}' }
	}
}

fn main() {
	println(text(Value(1)))
	println(text(Value('x')))
	println(text(none))
}
