type Value = int | string

const value = Value('abc')

fn main() {
	match value {
		int {
			println(value)
		}
		string {
			f := fn (value int) int {
				return value * 2
			}
			println(f(4))
			println(value.len)
		}
	}
}
