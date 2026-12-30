type Value = int | string

const value = Value('abc')

fn main() {
	if value is string {
		if true {
			mut value := 9
			value = 4
			value += 2
			value++
			println(value)
		}
		println(value.len)
	}
}
