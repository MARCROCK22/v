type Value = int | string

const value = Value('abc')

fn main() {
	if value is string {
		if true {
			value := Value(5)
			if value is int {
				println(value + 1)
			}
		}
		println(value.len)
	}
}
