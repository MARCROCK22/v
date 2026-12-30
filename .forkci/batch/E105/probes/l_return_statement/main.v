type Value = int | string

fn run(value Value) int {
	match value {
		int { return value + 1 }
		string { return value.len }
	}
}

fn main() {
	println(run(Value('abc')))
}
