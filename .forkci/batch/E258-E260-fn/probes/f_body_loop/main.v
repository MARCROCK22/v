fn opt(n int) ?int {
	if n > 0 {
		return n
	}
	return none
}

fn main() {
	x := opt(0) or {
		mut n := 0
		for i in 0 .. 4 {
			n += i
		}
		n
	}
	println(x)
}
