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
		if cur == none {
			return -5
		}
		mut n := 0
		for i in 0 .. 5 {
			if i >= 0 {
				y := cur
				n += num(y)
			}
			if i >= 0 {
				cur = maybe(num(cur) - 1)
			}
		}
		return n
	}
	println(f(3))
	println(f(none))
}
