fn half(n int) ?int {
	if n % 2 == 0 {
		return n / 2
	}
	return none
}

fn value() int {
	mut n := 5
	if n == 5 {
		n += half(1) or { 10 }
	} else {
		n -= half(1) or { 10 }
	}
	return n
}

fn main() {
	println(value())
}
