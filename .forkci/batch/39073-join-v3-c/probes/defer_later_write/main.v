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
	f := fn (start ?int) int {
		mut o := start
		if o == none {
			return -5
		}
		defer {
			y := o
			println(num(y))
		}
		o = maybe(-1)
		return 1
	}
	println(f(3))
	println(f(none))
}
