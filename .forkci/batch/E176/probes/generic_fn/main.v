type Value = int | string

const value = Value('abc')

fn number[T](n T) T {
	if value is string {
		value := n
		return value + n
	}
	return n
}

fn main() {
	println(number(4))
	println(number(1.5))
}
