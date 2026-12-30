fn half(n int) ?int {
	if n % 2 == 0 {
		return n / 2
	}
	return none
}

fn value() int {
	mut n := half(1) or { 7 }
	n += 1
	return n
}

fn main() {
	println(value())
}
