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

fn (mut b Box) clear() {
	b.o = none
}

fn main() {
	f := fn (start Box) int {
		mut b := start
		if b.o == none {
			return -5
		}
		b.clear()
		return num(b.o)
	}
	println(f(Box{3}))
	println(f(Box{}))
}
