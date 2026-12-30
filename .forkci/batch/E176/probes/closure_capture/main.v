type Value = int | string

const value = Value('abc')

fn main() {
	if value is string {
		n := 2
		f := fn [n] (value int) int {
			return value * n
		}
		println(f(4))
		println(value.len)
	}
}
