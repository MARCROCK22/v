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
		mut n := 0
		for cur != none && n < 50 {
			if v := cur {
				n += v
				cur = maybe(v - 1)
			}
		}
		return n
	}
	println(f(3))
	println(f(none))
}
