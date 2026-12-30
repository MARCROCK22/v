type Value = int | string

const value = Value('abc')

fn main() {
	if value is string {
		if value.len > 5 {
			println('long')
		} else {
			value := 9
			println(value + 1)
		}
		println(value.len)
	}
}
