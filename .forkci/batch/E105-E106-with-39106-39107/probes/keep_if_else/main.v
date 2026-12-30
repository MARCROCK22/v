type Value = int | string

const value = Value('abc')
const limit = 5

fn main() {
	if value !is string {
		println(0)
	} else {
		println(value.len)
	}
}
