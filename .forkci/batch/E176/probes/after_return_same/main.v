type Value = int | string

const value = Value('abc')

fn main() {
	if value !is string {
		return
	}
	println(value.len)
	value := 9
	println(value + 1)
}
