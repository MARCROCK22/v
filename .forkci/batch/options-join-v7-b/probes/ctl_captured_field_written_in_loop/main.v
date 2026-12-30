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
	f := fn [mut h] () int {
		mut n := 0
		for i in 0 .. 3 {
			y := h.o
			n += y + 1
			h.o = i
		}
		return n
	}
	return f()
}

fn main() {
	println(run(3))
	println(run(none))
}
