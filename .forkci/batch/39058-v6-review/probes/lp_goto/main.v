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
		mut k := 0
		again:
		k++
		if k > 8 {
			return -99
		}
		n += num(cur)
		if num(cur) < 0 {
			return n
		}
		cur = maybe(num(cur) - 1)
		unsafe {
			goto again
		}
		return n
	}
	println(f(3))
	println(f(none))
}
