type Value = int | string

fn run(value Value) {
	match value {
		string { println(value.len) }
		int { println(value + 1) }
	}
}

fn main() {
	run(Value('abc'))
}
