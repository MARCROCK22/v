type Value = int | string

const value = Value('abc')

fn main() {
	if value is string {
		n := unsafe {
			value := 9
			value + 1
		}
		println(n)
		println(value.len)
	}
}
