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

fn f(start ?int) int {
	mut o := start
	if o == none {
		return -5
	}
	if num(o) > 0 {
		o = maybe(-1)
		g := fn (o ?int) int {
			if o == none {
				return -6
			}
			return o
		}
		println(g(8))
		println(g(none))
	}
	return num(o)
}

fn main() {
	println(f(3))
	println(f(none))
}
