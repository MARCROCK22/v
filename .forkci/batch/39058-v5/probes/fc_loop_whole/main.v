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
	f := fn (start ?int) int {
		mut h := Box{
			o: start
		}
		if h.o == none {
			return -5
		}
		mut n := 0
		mut k := 3
		for _ in 0 .. 5 {
			y := h.o
			n += num(y)
			k--
			h = Box{
				o: maybe(k)
			}
		}
		return n
	}
	println(f(3))
	println(f(none))
}
