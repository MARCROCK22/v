type Value = int | string

const value = Value('abc')

fn main() {
	if value is string {
		if true {
			mut value := 9
			p := &value
			println(*p + 1)
		}
		println(value.len)
	}
}
