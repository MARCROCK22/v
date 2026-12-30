type Value = int | string

const value = Value('abc')

fn main() {
	if value is string {
		if true {
			a, value := 4, 6
			println(a + value)
		}
		println(value.len)
	}
}
