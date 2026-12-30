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
	f := fn (o ?int) int {
		if o == none {
			return -5
		}
		l := [1, 2].map(it + num(o))
		return l[0] + l[1]
	}
	println(f(3))
	println(f(none))
}
