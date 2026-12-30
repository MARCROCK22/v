type Value = int | string

const value = Value('abc')

fn main() {
	match value {
		int {
			println(value)
		}
		string {
			println(value.len)
			if true {
				value := 9
				println(value + 1)
			}
			println(value.len)
		}
	}
}
