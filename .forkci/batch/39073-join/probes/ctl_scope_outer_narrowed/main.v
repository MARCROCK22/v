fn next(n int) int {
	return n + 1
}

fn num(o ?int) int {
	return o or { -1 }
}

fn main() {
	o := ?int(4)
	if o == none {
		return
	}
	f := fn (p ?int) int {
		if p == none {
			return -5
		}
		return num(p)
	}
	println(f(3))
	println(o + 1)
}
