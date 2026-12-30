fn next(n int) int {
	return n + 1
}

fn num(o ?int) int {
	return o or { -1 }
}

fn f(o ?int) int {
	if o == none {
		return -5
	}
	g := fn (o ?int) int {
		if o == none {
			return -5
		}
		return o + 1
	}
	return g(3) + g(none)
}

fn main() {
	println(f(1))
}
