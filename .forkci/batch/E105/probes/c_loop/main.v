type Value = int | string

const value = Value('abc')

fn main() {
	for i in 0 .. 2 {
		match value {
			int { println(value + i) }
			string { println(value[i].ascii_str()) }
		}
	}
}
