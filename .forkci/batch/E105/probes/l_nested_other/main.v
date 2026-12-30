type Value = int | string

fn run(value Value, other Value) {
	match value {
		int { println(value) }
		string {
			match other {
				string { println(other) }
				int { println(other + value.len) }
			}
			println(value)
		}
	}
}

fn main() {
	run(Value('abc'), Value(7))
}
