type Value = int | string

const value = Value('abc')

fn main() {
	if value is string {
		println(value.len)
	}
	if value is int {
		println(value + 1)
	} else {
		println('text')
	}
}
