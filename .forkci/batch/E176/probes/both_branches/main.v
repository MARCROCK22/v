type Value = int | string

const value = Value('abc')

fn main() {
	if value is string {
		if value.len > 2 {
			value := 9
			println(value + 1)
		} else {
			value := 8
			println(value + 1)
		}
		println(value.len)
	}
}
