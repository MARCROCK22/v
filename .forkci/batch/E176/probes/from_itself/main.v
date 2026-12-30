type Value = int | string

const value = Value('abc')

fn main() {
	if value is string {
		value := value.len
		println(value + 1)
	}
}
