type Value = int | string

const value = Value('abc')

fn main() {
	if value is string {
		numbers := [1, 2].map(|value| value)
		println(numbers[1] + 1)
		println(value.len)
	}
}
