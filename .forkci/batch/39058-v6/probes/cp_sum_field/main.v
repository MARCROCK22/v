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
	f := fn (h Pet) int {
		if h.v !is Cat {
			return -5
		}
		w := h.v
		return w.n
	}
	println(f(Pet{ v: Cat{ n: 4 } }))
	println(f(Pet{ v: 2 }))
}
