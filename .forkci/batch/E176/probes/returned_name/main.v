type Value = int | string

const value = Value('abc')

fn number() int {
	if value is string {
		value := value.len + 4
		return value
	}
	return 0
}

fn main() {
	println(number())
}
