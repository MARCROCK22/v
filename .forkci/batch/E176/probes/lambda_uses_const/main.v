type Value = int | string

const value = Value('abc')

fn main() {
	if value is string {
		println([1, 2].map(|n| n + value.len))
		println(value.len)
	}
}
