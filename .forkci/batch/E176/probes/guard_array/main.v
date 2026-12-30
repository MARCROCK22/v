type Value = int | string

const value = Value('abc')

fn main() {
	if value is string {
		list := [5, 6]
		if value := list[1] {
			println(value + 1)
		}
		println(value.len)
	}
}
