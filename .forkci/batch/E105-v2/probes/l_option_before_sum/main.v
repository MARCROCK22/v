fn get(n int) ?int {
	return n
}

type Value = int | string

fn run(value Value, maybe ?int) {
	if maybe != none && value is int && value > maybe {
		println('yes')
	} else {
		println('no')
	}
}

fn main() {
	run(Value(7), get(5))
}
