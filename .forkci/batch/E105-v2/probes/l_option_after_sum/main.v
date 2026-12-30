fn get(n int) ?int {
	return n
}

type Value = int | string

fn run(value Value, maybe ?int) {
	if value is string && maybe != none && maybe > value.len {
		println('yes')
	} else {
		println('no')
	}
}

fn main() {
	run(Value('abc'), get(5))
}
