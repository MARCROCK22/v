fn num(o ?int) int {
	return o or { -1 }
}

fn maybe(n int) ?int {
	if n < 0 {
		return none
	}
	return n
}


fn f(start ?int) int {
	o := start
	if o == none {
		return -5
	}
	p := &o
	return *p or { 0 }
}

fn main() {
	println(f(3))
	println(f(none))
}
