fn opt(n int) ?int {
	if n > 0 {
		return n
	}
	return none
}

fn main() {
	x := opt(0) or {
		a := 3
		b := a + 1
		a * b
	}
	println(x)
}
