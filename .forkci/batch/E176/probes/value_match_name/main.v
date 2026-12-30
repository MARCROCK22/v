type Value = int | string

const value = Value('abc')

fn main() {
	if value is string {
		n := match value.len {
			3 {
				value := 9
				value
			}
			else {
				0
			}
		}
		println(n + 1)
		println(value.len)
	}
}
