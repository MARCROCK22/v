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
		if value := small(12) {
			println(value + 1)
		} else {
			println(value.len)
		}
		println(value.len)
	}
}
