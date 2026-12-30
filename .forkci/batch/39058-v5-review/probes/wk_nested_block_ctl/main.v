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
	f := fn [o] (c bool) int {
		if c {
			if o == none {
				return -5
			}
			return o or { 0 }
		}
		return 1
	}
	println(f(true))
	println(num(o))
}
