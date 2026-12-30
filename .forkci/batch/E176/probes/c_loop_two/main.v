type Value = int | string

const value = Value('abc')

fn main() {
	if value is string {
		for i, value := 0, 5; i < 2; i++ {
			println(value + i)
		}
		println(value.len)
	}
}
