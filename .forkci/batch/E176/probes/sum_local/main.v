type Value = int | string

const value = Value('abc')

fn main() {
	if value is string {
		if true {
			value := Value(5)
			println(value)
			println(value is int)
		}
		println(value.len)
	}
}
