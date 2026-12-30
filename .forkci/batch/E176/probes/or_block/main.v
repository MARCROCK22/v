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
		n := small(12) or {
			value := 9
			value + 1
		}
		println(n)
		println(value.len)
	}
}
