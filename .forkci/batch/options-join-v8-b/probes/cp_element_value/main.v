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
		l := [start]
		if l[0] == none {
			return -5
		}
		y := l[0]
		return y + 1
	}
	println(f(3))
	println(f(none))
}
