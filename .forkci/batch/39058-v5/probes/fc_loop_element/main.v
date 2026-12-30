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
		mut l := [start]
		if l[0] == none {
			return -5
		}
		mut n := 0
		mut k := 3
		for _ in 0 .. 5 {
			y := l[0]
			n += num(y)
			k--
			l[0] = maybe(k)
		}
		return n
	}
	println(f(3))
	println(f(none))
}
