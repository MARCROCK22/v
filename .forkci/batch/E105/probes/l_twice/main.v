type Value = int | string

fn run(value Value) {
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
	run(Value('abc'))
}
