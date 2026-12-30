type Value = int | string

const value = Value('abc')

fn main() {
	if value is string {
		unsafe {
			value := 9
			println(value + 1)
		}
		println(value.len)
	}
}
