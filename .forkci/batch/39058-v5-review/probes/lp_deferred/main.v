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
	f := fn (start ?int) int {
		mut o := start
		if o == none {
			return -5
		}
		defer {
			println(num(o))
		}
		o = maybe(-1)
		return 1
	}
	println(f(3))
	println(f(none))
}
