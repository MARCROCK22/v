fn opt(n int) ?int {
	if n > 0 {
		return n
	}
	return none
}

fn main() {
	x := opt(0) or { opt(-1) or { opt(-2) or { 9 } } }
	println(x)
}
