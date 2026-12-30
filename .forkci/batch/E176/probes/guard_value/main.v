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
		n := if value := small(8) { value } else { 0 }
		println(n + 1)
		println(value.len)
	}
}
