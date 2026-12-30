fn num(o ?int) int {
	return o or { -1 }
}

fn maybe(n int) ?int {
	if n < 0 {
		return none
	}
	return n
}

struct Cat {
	n int
}

type Value = Cat | int

struct Box {
	o ?int
}

fn main() {
	f := fn (b Box) int {
		if b.o == none {
			return -5
		}
		g := fn (b Box) int {
			return num(b.o)
		}
		return num(b.o) + 10 * g(Box{})
	}
	println(f(Box{ o: 3 }))
	println(f(Box{}))
}
