type Value = int | string

const value = Value('abc')

fn main() {
	if value is string {
		f := fn (value int) int {
			return value * 2
		}
		println(f(4))
		println(value.len)
	}
}
