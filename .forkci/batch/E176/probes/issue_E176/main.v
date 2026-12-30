type Value = int | string

const value = Value('abc')

fn main() {
	if value is string {
		println(value.len)
		if true {
			value := 9
			println(value + 1)
		}
		println(value.len)
	}
}
