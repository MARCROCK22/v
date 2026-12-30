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
	f := fn (mut h Box) int {
		if h.o == none {
			return -5
		}
		mut n := 0
		mut k := 3
		for _ in 0 .. 5 {
			y := h.o
			n += num(y)
			k--
			h.o = maybe(k)
		}
		return n
	}
	mut a := Box{ o: 3 }
	println(f(mut a))
	mut b := Box{}
	println(f(mut b))
}
