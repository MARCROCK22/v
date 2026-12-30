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
	mut o := maybe(3)
	if o == none {
		return
	}
	o = maybe(4)
	f := fn () int {
		o := maybe(4)
		if o == none {
			return -5
		}
		return o or { 0 }
	}
	println(f())
	println(num(o))
}
