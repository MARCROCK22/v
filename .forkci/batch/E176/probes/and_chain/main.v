type Value = int | string

const value = Value('abc')

fn main() {
	if value is string && value.len == 3 {
		value := 9
		println(value + 1)
	}
}
