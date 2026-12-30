type Value = int | string

const value = Value('abc')

fn main() {
	if value is string {
		if true {
			mut value := Value(5)
			if value is int {
				println(value + 1)
			}
			value = Value('hello')
			if value is string {
				println(value.len)
			}
		}
		println(value.len)
	}
}
