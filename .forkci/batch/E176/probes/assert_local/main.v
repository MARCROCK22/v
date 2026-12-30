type Value = int | string

const value = Value('abc')

fn main() {
	if value is string {
		if true {
			value := 9
			assert value + 1 == 10
		}
		assert value.len == 3
		println('ok')
	}
}
