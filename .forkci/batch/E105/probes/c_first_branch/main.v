type Value = int | string

const value = Value('abc')

fn run() {
	match value {
		string { println(value.len) }
		int { println(value + 1) }
	}
}

fn main() {
	run()
}
