fn next(n int) int {
	return n + 1
}

fn num(o ?int) int {
	return o or { -1 }
}

fn main() {
	f := fn (o ?int) int {
		if o == none {
			return -5
		}
		g := fn (p ?int) int {
			if p == none {
				return -5
			}
			return p + 1
		}
		return g(o) + g(none) + o
	}
	println(f(3))
	println(f(none))
}
