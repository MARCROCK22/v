type Value = int | string

const value = Value('abc')

fn main() {
	if value is string {
		n := if value.len > 2 {
			value := [4, 5]
			value.last()
		} else {
			0
		}
		println(n)
		println(value.len)
	}
}
