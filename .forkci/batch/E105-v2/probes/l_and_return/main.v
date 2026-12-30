type Value = int | string

fn run(value Value) bool {
	return value is string && value.len == 3
}

fn main() {
	println(run(Value('abc')))
}
