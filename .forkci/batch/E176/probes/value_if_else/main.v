type Value = int | string

const value = Value('abc')

fn main() {
	if value is string {
		n := if value.len > 5 {
			0
		} else {
			value := 9
			value
		}
		println(n + 1)
		println(value.len)
	}
}
