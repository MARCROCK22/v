fn num(o ?int) int {
	return o or { -1 }
}

fn maybe(n int) ?int {
	if n < 0 {
		return none
	}
	return n
}

struct Cat {
	n int
}

type Value = Cat | int

fn main() {
	f := fn (o ?int) int {
		if o == none {
			return -5
		}
		g := fn () int {
			mut o := maybe(1)
			if o == none {
				return -6
			}
			o = maybe(-1)
			if o == none {
				return -7
			}
			return 0
		}
		return g() * 10 + o + 1
	}
	println(f(3))
	println(f(none))
}
