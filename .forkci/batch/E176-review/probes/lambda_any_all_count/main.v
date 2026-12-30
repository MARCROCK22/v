type Value = int | string

const value = Value('abc')

fn main() {
	if value is string {
		println([1, 2].any(|value| value == 2))
		println([1, 2].all(|value| value == 2))
		println([1, 2, 2].count(|value| value == 2))
		println(value.len)
	}
}
