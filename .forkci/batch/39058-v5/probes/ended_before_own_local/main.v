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
		if num(o) > 0 {
			o = maybe(-1)
			g := fn () int {
				o := maybe(8)
				if o == none {
					return -6
				}
				return o
			}
			println(g())
		}
		return num(o)
	}
	println(f(3))
	println(f(none))
}
