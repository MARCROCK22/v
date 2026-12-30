type Value = int | string

fn value() ?Value {
	return Value(5)
}

const x = value()

fn run() {
	if x != none {
		println(x)
	}
}

fn main() {
	run()
}
