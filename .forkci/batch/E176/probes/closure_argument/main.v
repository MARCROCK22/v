type Value = int | string

const value = Value('abc')

fn run(f fn (int) int) int {
	return f(5)
}

fn main() {
	if value is string {
		println(run(fn (value int) int {
			return value + 1
		}))
		println(value.len)
	}
}
