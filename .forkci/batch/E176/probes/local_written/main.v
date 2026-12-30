type Value = int | string

fn main() {
	mut value := Value('abc')
	if mut value is string {
		println(value.len)
		if true {
			value = Value(9)
		}
		println(value)
	}
}
