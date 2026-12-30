type Value = int | string

fn run(value Value) int {
	return match value {
		string { value.len }
		int { value + 1 }
	}
}

fn main() {
	println(run(Value('abc')))
}
