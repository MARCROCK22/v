fn opt(n int) ?int {
	if n > 0 {
		return n
	}
	return none
}

const x = opt(0) or {
	a := 3
	b := a + 1
	a * b
}

fn main() {
	println(x)
}
