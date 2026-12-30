type Value = int | string

fn run(value Value) {
	if value !is string || value.len != 3 {
		println('no')
	} else {
		println('yes')
	}
}

fn main() {
	run(Value('abc'))
}
