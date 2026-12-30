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
	println(f(3))
	println(f(none))
}

fn f(o ?int) int {
	if o == none {
		return -5
	}
	p := maybe(3)
	return if o == p { 1 } else { 0 }
}
