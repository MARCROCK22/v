type Value = int | string

fn run(value Value) {
	if value is string && value.len == 3 && value[0] == `a` {
		println('yes')
	}
}

fn main() {
	run(Value('abc'))
}
