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

fn f(h Box) int {
	if h.o == none {
		return -5
	}
	mut n := 0
	for _ in 0 .. 3 {
		y := h.o
		n += num(y)
	}
	return n
}

fn main() {
	println(f(Box{ o: 3 }))
	println(f(Box{}))
}
