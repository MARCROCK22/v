type Value = int | string

const value = Value('abc')

fn main() {
	if value is string {
		for i in 0 .. 2 {
			value := i * 10
			println(value + 1)
		}
		println(value.len)
	}
}
