fn opt(n int) ?int {
	if n > 0 {
		return n
	}
	return none
}

fn main() {
	x := match opt(0) or { 5 } {
		5 { 'five' }
		else { 'other' }
	}
	println(x)
}
