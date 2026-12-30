type Value = int | string

const value = Value('abc')

fn main() {
	if true {
		value := Value(9)
		if value is int {
			println(value + 1)
		}
	}
	if value is string {
		println(value.len)
	}
}
