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
	mut o := maybe(3)
	if o == none {
		return
	}
	redundant := fn [o] () int {
		return o or { 0 }
	}
	o = maybe(4)
	f := fn [o] () int {
		if o == none {
			return -5
		}
		return o or { 0 }
	}
	g := fn (o ?int) int {
		if o == none {
			return -5
		}
		return o or { 0 }
	}
	println('${redundant()} ${f()} ${g(none)} ${g(6)}')
}
