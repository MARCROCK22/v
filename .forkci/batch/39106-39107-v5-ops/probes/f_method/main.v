struct Half {
	by int
}

fn (h Half) of(n int) ?int {
	if n % h.by == 0 {
		return n / h.by
	}
	return none
}

fn value() int {
	thirds := Half{
		by: 3
	}
	mut n := 5
	n += thirds.of(9) or { 10 }
	n -= thirds.of(1) or { 2 }
	return n
}

fn main() {
	println(value())
}
