type Value = int | string

const value = Value('abc')

fn main() {
	if value is string {
		n := if value.len > 2 {
			value := 9
			value
		} else {
			0
		}
		println(n + 1)
		println(value.len)
	}
}
