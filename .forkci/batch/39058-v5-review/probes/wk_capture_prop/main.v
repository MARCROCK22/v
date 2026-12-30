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
	f := fn [o] () ?int {
		if o == none {
			return none
		}
		return o? + 1
	}
	println(num(f()))
	println(num(o))
}
