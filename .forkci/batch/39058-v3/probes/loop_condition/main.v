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
		mut k := 0
		for k < 5 {
			y := cur
			n += num(y)
			cur = maybe(num(cur) - 1)
			k++
		}
		return n
	}
	println(f(3))
	println(f(none))
}
