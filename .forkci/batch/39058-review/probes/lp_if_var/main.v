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
		for _ in 0 .. 10 {
			if v := cur {
				n += v
				cur = maybe(v - 1)
			} else {
				break
			}
		}
		return n
	}
	println(f(3))
	println(f(none))
}
