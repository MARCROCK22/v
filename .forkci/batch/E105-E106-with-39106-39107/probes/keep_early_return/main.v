type Value = int | string

const value = Value('abc')
const limit = 5

fn main() {
	if value !is string {
		return
	}
	println(value.len)
}
