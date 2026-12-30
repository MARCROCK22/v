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
		g := fn () int {
			mut o := maybe(4)
			o = none
			return num(o)
		}
		return o + g()
	}
	println(f(3))
	println(f(none))
}
