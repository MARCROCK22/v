fn num(o ?int) int {
	return o or { -1 }
}

fn maybe(n int) ?int {
	if n < 0 {
		return none
	}
	return n
}

struct Box {
mut:
	o ?int
}

fn main() {
	println(f(3))
	println(f(none))
}

fn f(o ?int) int {
	if o == none {
		return -5
	}
	mut b := Box{
		o: o
	}
	b.o = none
	return num(b.o) + num(o)
}
