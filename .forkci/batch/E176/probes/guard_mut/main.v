type Value = int | string

const value = Value('abc')

fn small(n int) ?int {
	if n > 9 {
		return none
	}
	return n
}

fn main() {
	if value is string {
		if mut value := small(8) {
			value += 3
			println(value)
		}
		println(value.len)
	}
}
