type Value = int | string

const value = Value('abc')

fn main() {
	f := fn () int {
		return match value {
			int { value + 1 }
			string { value.len }
		}
	}
	println(f())
}
