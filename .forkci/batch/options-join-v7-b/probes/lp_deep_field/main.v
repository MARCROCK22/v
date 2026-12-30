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
		mut a := Outer{
			b: Box{
				o: start
			}
		}
		if a.b.o == none {
			return -5
		}
		mut n := 0
		mut k := 3
		for _ in 0 .. 5 {
			y := a.b.o
			n += num(y)
			k--
			a.b = Box{
				o: maybe(k)
			}
		}
		return n
	}
	println(f(3))
	println(f(none))
}
