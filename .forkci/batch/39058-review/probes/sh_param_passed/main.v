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
		g := fn (o ?int) int {
			return num(o)
		}
		return num(o) + 10 * g(none)
	}
	println(f(3))
	println(f(none))
}
