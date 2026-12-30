fn num(o ?int) int {
	return o or { -1 }
}

fn maybe(n int) ?int {
	if n < 0 {
		return none
	}
	return n
}

fn f(mut o ?int) int {
	if o == none {
		return -5
	}
	g := fn [mut o] () {
		o = none
		if o == none {
			return
		}
		println(num(o))
	}
	g()
	return o + 1
}

fn main() {
	mut p := maybe(3)
	println(f(mut p))
}
