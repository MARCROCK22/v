type Value = int | string

fn get() ?Value {
	return Value('abc')
}

const x = get()

fn run() {
	if x != none {
		if x is string {
			println(x.len)
		}
	}
}

fn main() {
	run()
}
