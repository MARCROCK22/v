fn opt(n int) ?int {
	if n > 0 {
		return n
	}
	return none
}

fn main() {
	x := opt(0) or {
		println('body')
		5
	}
	println(x)
}
