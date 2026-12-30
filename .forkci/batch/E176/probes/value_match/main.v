type Value = int | string

const value = Value('abc')

fn main() {
	if value is string {
		n := match value.len {
			3 {
				value := 9
				value + 1
			}
			else {
				0
			}
		}
		println(n)
		println(value.len)
	}
}
