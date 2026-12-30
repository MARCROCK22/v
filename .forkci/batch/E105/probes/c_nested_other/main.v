type Value = int | string

const value = Value('abc')
const other = Value(7)

fn run() {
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
	run()
}
