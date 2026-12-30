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
	f := fn (start ?int, c bool) int {
		mut o := start
		if o == none {
			return -5
		}
		if c {
			o = maybe(-1)
		}
		return num(o)
	}
	println(f(3, true))
	println(f(3, false))
	println(f(none, true))
	println(f(none, false))
}
