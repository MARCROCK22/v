fn num(o ?int) int {
	return o or { -1 }
}

fn maybe(n int) ?int {
	if n < 0 {
		return none
	}
	return n
}

fn main() {
	f := fn (o ?int) int {
		if o == none {
			return -5
		}
		g := fn (o ?int) bool {
			return o == none
		}
		return if g(none) && !g(1) { num(o) } else { -8 }
	}
	println(f(3))
	println(f(none))
}
