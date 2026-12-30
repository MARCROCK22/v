type Value = int | string

const value = Value('abc')
const limit = 5

fn main() {
	if value is int {
		println(value + 1)
	} else if value is string {
		println(value.len)
	}
}
