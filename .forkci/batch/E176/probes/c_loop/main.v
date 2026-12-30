type Value = int | string

const value = Value('abc')

fn main() {
	if value is string {
		for value := 0; value < 2; value++ {
			println(value + 1)
		}
		println(value.len)
	}
}
