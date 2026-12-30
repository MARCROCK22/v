type Value = int | string

const value = Value('abc')

fn main() {
	if value is string {
		println([1, 2].map(|value| value * 2))
		println(value.len)
	}
}
