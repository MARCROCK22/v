type Value = int | string

const value = Value('abc')

fn run() {
	match value {
		int { println(value) }
		string { println(value.len) }
	}
	match value {
		int { println(value) }
		string { println(value.to_upper()) }
	}
}

fn main() {
	run()
}
