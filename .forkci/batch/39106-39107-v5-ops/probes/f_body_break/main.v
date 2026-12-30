fn half(n int) ?int {
	if n % 2 == 0 {
		return n / 2
	}
	return none
}

fn value() int {
	mut n := 5
	for i in 2 .. 9 {
		n += half(i) or { break }
	}
	return n
}

fn main() {
	println(value())
}
