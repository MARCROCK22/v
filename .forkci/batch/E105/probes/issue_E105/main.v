type Value = int | string

const value = Value('abc')

fn main() {
	match value {
		int { println(value + 1) }
		string { println(value.len) }
	}
}
