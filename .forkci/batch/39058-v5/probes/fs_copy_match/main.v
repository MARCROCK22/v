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
		return match w {
			Cat { w.n }
			int { w }
		}
	}
	println(f(Pet{ v: Cat{1} }))
	println(f(Pet{ v: 2 }))
}
