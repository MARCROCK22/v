type Value = int | string

const value = Value('abc')

fn main() {
	if true {
		value := 9
		println(value + 1)
	}
	println(value)
	if value is string {
		println(value.len)
	}
}
