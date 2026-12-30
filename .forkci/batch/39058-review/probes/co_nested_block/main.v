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
	f := fn (o ?int, c bool) int {
		mut n := 0
		if c {
			if o == none {
				return -5
			}
			n = num(o)
		}
		return n + (o or { 7 })
	}
	println(f(3, true))
	println(f(3, false))
	println(f(none, true))
	println(f(none, false))
}
