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
	f := fn (p Pet) int {
		mut h := p
		if h.v !is Cat {
			return -5
		}
		mut n := 0
		for i in 0 .. 3 {
			w := h.v
			n += match w {
				Cat { w.n * 100 }
				int { w }
			}
			h.v = Value(i + 1)
		}
		return n
	}
	println(f(Pet{ v: Cat{ n: 4 } }))
	println(f(Pet{ v: 2 }))
}
