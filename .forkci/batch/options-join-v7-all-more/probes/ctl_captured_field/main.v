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

struct Outer {
mut:
	b Box
}

struct Cat {
	n int
}

type Value = Cat | int

struct Pet {
mut:
	v Value
}

fn run(start ?int) int {
	mut h := Box{
		o: start
	}
	if h.o == none {
		return -5
	}
	f := fn [h] () int {
		y := h.o
		return y + 1
	}
	return f()
}

fn main() {
	println(run(3))
	println(run(none))
}
