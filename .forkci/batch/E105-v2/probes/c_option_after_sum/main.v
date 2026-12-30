fn get(n int) ?int {
	return n
}

type Value = int | string

const value = Value('abc')
const maybe = get(5)

fn run() {
	if value is string && maybe != none && maybe > value.len {
		println('yes')
	} else {
		println('no')
	}
}

fn main() {
	run()
}
