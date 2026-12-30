type Value = int | string

const value = Value('abc')

fn main() {
	if value is string {
		if true {
			value := [4, 5]
			println(value[1])
			println(value.len)
		}
		println(value.len)
	}
}
