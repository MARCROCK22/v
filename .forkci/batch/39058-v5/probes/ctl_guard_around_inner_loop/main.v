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
		mut n := 0
		for _ in 0 .. 1 {
			if o == none {
				return -5
			}
			for i in 0 .. 3 {
				x := o
				n += x + 1
				o = i
			}
		}
		return n
	}
	println(f(3))
	println(f(none))
}
