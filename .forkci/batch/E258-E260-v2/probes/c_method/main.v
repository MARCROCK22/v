struct Half {
	by int
}

fn (h Half) of(n int) ?int {
	if n % h.by == 0 {
		return n / h.by
	}
	return none
}

fn yes() bool {
	return true
}

const x = if yes() {
	thirds := Half{
		by: 3
	}
	mut n := 5
	n += thirds.of(9) or { 10 }
	n -= thirds.of(1) or { 2 }
	n
} else {
	0
}

fn main() {
	println(x)
}
