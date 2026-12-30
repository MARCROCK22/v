fn half(n int) ?int {
	if n % 2 == 0 {
		return n / 2
	}
	return none
}

fn value() int {
	mut n := 5
	n = half(8) or { 7 }
	n += 1
	return n
}

fn main() {
	println(value())
}
