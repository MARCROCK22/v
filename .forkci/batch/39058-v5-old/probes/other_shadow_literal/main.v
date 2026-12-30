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
		g := fn (o ?int) int {
			if o == none {
				return -5
			}
			return o + 1
		}
		return g(3) + g(none)
	}
	println(f(1))
}
