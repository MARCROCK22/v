type Value = int | string

const value = Value('abc')

fn main() {
	if value is string {
		f := fn () int {
			value := 9
			return value + 1
		}
		println(f())
		println(value.len)
	}
}
