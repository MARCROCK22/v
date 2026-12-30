type Value = int | string

const value = Value('abc')

fn main() {
	if value is string {
		f := fn () int {
			if value is string {
				return value.len
			}
			return 0
		}
		println(f())
		println(value.len)
	}
}
