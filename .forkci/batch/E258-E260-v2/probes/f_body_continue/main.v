fn half(n int) ?int {
	if n % 2 == 0 {
		return n / 2
	}
	return none
}

fn value() int {
	mut n := 0
	for i in 0 .. 5 {
		n += half(i) or { continue }
	}
	return n
}

fn main() {
	println(value())
}
