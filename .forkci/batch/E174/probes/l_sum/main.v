type Value = int | string

fn value() ?Value {
	return Value(5)
}

fn run(x ?Value) {
	if x != none {
		println(x)
	}
}

fn main() {
	run(value())
}
