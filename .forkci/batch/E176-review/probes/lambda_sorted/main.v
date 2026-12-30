type Value = int | string

const value = Value('abc')

fn main() {
	if value is string {
		println([3, 1, 2].sorted(|value, other| value < other))
		println(value.len)
	}
}
