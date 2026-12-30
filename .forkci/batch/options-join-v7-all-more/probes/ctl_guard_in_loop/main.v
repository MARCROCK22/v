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
		mut o := start
		mut h := Box{
			o: start
		}
		mut n := 0
		for _ in 0 .. 9 {
			if o == none {
				return n
			}
			if h.o == none {
				return n
			}
			x := o
			y := h.o
			n += x + y + 1
			o = maybe(x - 1)
			h.o = maybe(y - 1)
		}
		return n
	}
	println(f(3))
	println(f(none))
}
