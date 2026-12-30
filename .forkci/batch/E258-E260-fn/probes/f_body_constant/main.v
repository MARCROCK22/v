const other = 5

fn opt(n int) ?int {
	if n > 0 {
		return n
	}
	return none
}

fn main() {
	x := opt(0) or { other + 1 }
	println(x)
}
