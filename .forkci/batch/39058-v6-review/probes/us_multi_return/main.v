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
	f := fn (o ?int) (?int, int) {
		if o == none {
			return none, -5
		}
		return o, 1
	}
	x, n := f(3)
	println(num(x) + n)
	y, k := f(none)
	println(num(y) + k)
}
