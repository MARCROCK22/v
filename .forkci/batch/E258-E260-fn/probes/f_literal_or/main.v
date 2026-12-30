fn opt(n int) ?int {
	if n > 0 {
		return n
	}
	return none
}

fn main() {
	x := fn (n int) int {
		return opt(n) or { 10 }
	}
	println('${x(0)} ${x(3)}')
}
