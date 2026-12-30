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
		mut cur := start
		mut n := 0
		for _ in 0 .. 2 {
			if cur == none {
				return -5
			}
			y := cur
			n += y * 2
			cur = maybe(num(cur) - 1)
		}
		return n
	}
	println(f(3))
	println(f(none))
}
