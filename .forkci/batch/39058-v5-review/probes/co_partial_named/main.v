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
	println(f(3, true))
	println(f(3, false))
	println(f(none, true))
	println(f(none, false))
}

fn f(o ?int, c bool) int {
	if o == none {
		if c {
			return -5
		}
	}
	return o or { 7 }
}
