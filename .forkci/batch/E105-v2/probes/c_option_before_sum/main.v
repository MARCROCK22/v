fn get(n int) ?int {
	return n
}

type Value = int | string

const value = Value(7)
const maybe = get(5)

fn run() {
	if maybe != none && value is int && value > maybe {
		println('yes')
	} else {
		println('no')
	}
}

fn main() {
	run()
}
