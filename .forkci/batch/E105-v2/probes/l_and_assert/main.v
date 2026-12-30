type Value = int | string

fn run(value Value) {
	assert value is string && value.len == 3
	println('ok')
}

fn main() {
	run(Value('abc'))
}
