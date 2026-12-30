type Value = int | string

const value = Value('abc')

fn run() {
	match value {
		int { println(value + 1) }
		else { println(value) }
	}
}

fn main() {
	run()
}
