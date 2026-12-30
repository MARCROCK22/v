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

fn main() {
	f := fn (start ?int) int {
		mut h := Box{
			o: start
		}
		if h.o == none {
			return -5
		}
		mut n := [0]
		defer {
			y := h.o
			n[0] = num(y)
			h.o = none
		}
		return 1
	}
	println(f(3))
	println(f(none))
}
