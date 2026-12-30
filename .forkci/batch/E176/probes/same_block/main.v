type Value = int | string

const value = Value('abc')

fn main() {
	if value is string {
		println(value.len)
		value := 9
		println(value + 1)
	}
}
