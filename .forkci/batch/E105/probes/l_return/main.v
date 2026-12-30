type Value = int | string

fn run(value Value) int {
	return match value {
		int { value + 1 }
		string { value.len }
	}
}

fn main() {
	println(run(Value('abc')))
}
