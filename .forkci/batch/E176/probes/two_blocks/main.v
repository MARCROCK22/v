type Value = int | string

const value = Value('abc')

fn main() {
	if value is string {
		if true {
			value := 9
			println(value + 1)
		}
		if true {
			value := 1.5
			println(value * 2)
		}
		println(value.len)
	}
}
