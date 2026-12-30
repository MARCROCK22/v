fn half(n int) ?int {
	if n % 2 == 0 {
		return n / 2
	}
	return none
}

fn value() int {
	mut n := 0
	for i := 0; i < 6; i += half(1) or { 2 } {
		n += i
	}
	return n
}

fn main() {
	println(value())
}
