type Value = int | string

const value = Value('abc')

fn main() {
	if value is string {
		mut list := [3, 1, 2]
		list.sort(|value, other| value < other)
		println(list)
		println(value.len)
	}
}
