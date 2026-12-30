type Value = int | string

const value = Value('abc')

fn show(value Value) {
	match value {
		string { println(value.len) }
		int { println(value + 1) }
	}
}

fn main() {
	show(5)
	show(value)
}
