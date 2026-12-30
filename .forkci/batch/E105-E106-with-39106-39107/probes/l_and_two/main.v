type Value = int | string

fn run(value Value, other Value) {
	if value is string && other is int && value.len + other == 10 {
		println('yes')
	}
}

fn main() {
	run(Value('abc'), Value(7))
}
