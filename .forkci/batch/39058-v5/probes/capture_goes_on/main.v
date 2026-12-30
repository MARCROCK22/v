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
		g := fn [o] () int {
			h := fn [o] () int {
				return o + 1
			}
			return h() + o
		}
		return g()
	}
	println(f(3))
	println(f(none))
}
