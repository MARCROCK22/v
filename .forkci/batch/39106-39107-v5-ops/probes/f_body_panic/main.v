fn half(n int) ?int {
	if n % 2 == 0 {
		return n / 2
	}
	return none
}

fn value() int {
	mut n := 5
	n += half(4) or { panic('no') }
	return n
}

fn main() {
	println(value())
}
