type Value = int | string

const value = Value('abc')

fn main() {
	if value is string {
		println([1, 2, 3].filter(|value| value > 1))
		println(value.len)
	}
}
