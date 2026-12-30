fn num(o ?int) int {
	return o or { -1 }
}

fn maybe(n int) ?int {
	if n < 0 {
		return none
	}
	return n
}

fn main() {
	f := fn (start ?int) int {
		mut cur := start
		if cur == none {
			return -5
		}
		mut n := 0
		for _ in 0 .. 5 {
			y := cur
			n += num(y)
			cur = maybe(num(cur) - 1)
		}
		return n
	}
	println(f(3))
	println(f(none))
}
