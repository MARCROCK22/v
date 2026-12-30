type Value = int | string

const value = Value('abc')

fn main() {
	if value is string {
		if true {
			a, value := if value.len > 2 { 4, 6 } else { 1, 2 }
			println(a + value)
		}
		println(value.len)
	}
}
