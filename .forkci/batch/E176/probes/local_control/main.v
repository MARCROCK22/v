type Value = int | string

const other = Value('abc')

fn main() {
	value := Value('abc')
	if value is string {
		println(value.len)
		if true {
			n := 9
			println(n + 1)
		}
		println(value.len)
	}
	println(other)
}
