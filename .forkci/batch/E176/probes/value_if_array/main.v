type Value = int | string

const value = Value('abc')

fn main() {
	if value is string {
		list := if value.len > 2 {
			value := [4, 5]
			value
		} else {
			[0]
		}
		println(list)
		println(value.len)
	}
}
