type Value = int | string

fn get() ?Value {
	return Value('abc')
}

fn run(x ?Value) {
	if x != none {
		if x is string {
			println(x.len)
		}
	}
}

fn main() {
	run(get())
}
