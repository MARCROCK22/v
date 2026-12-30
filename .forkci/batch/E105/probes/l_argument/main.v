type Value = int | string

fn run(value Value) {
	println(match value {
		int { value + 1 }
		string { value.len }
	})
}

fn main() {
	run(Value('abc'))
}
