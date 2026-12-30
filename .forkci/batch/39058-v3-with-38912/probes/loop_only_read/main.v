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

fn main() {
	f := fn (o ?int) int {
		if o == none {
			return -5
		}
		mut n := 0
		for _ in 0 .. 2 {
			y := o
			n += y * 2
		}
		return n
	}
	println(f(3))
	println(f(none))
}
