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
	f := fn (start ?int) int {
		mut o := start
		if o == none {
			return -5
		}
		g := fn [mut o] () int {
			o = maybe(-1)
			if o == none {
				return -6
			}
			return 0
		}
		return g() * 10 + num(o)
	}
	println(f(3))
	println(f(none))
}
