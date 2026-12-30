type Value = int | string

const value = Value('abc')

const other = Value(5)

fn run() {
	match value {
		int { println(value + 1) }
		string {
			match other {
				string { println(other.len + value.len) }
				int { println(other + value.len) }
			}
			println(value.len)
		}
	}
}

fn main() {
	run()
}
