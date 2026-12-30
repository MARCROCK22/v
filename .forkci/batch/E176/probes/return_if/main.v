type Value = int | string

const value = Value('abc')

fn number() int {
	if value is string {
		return if value.len > 2 {
			value := 9
			value + 1
		} else {
			value.len
		}
	}
	return 0
}

fn main() {
	println(number())
}
