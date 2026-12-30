type Value = int | string

const value = Value('abc')

fn main() {
	if value is string {
		if true {
			value := 'xy'
			println(value.len)
		}
		println(value.len)
	}
}
