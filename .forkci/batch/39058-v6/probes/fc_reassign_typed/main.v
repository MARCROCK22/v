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
	f := fn (h Box) int {
		if h.o == none {
			return -5
		}
		mut x := ?int(h.o)
		x = maybe(8)
		if v := x {
			return v
		}
		return 0
	}
	println(f(Box{ o: 3 }))
	println(f(Box{}))
}
