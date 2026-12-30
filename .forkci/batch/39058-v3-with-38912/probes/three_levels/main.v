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
		g := fn (o string) int {
			h := fn (o ?int) int {
				k := fn [o] () int {
					return num(o)
				}
				return k()
			}
			return h(none) + o.len
		}
		return g('abc') * 10 + num(o)
	}
	println(f(3))
	println(f(none))
}
