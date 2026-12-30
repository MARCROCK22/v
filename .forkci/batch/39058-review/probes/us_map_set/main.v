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
	f := fn (o ?int) int {
		if o == none {
			return -5
		}
		mut m := map[string]?int{}
		m['a'] = o
		m['b'] = none
		return num(m['a']) + num(m['b'])
	}
	println(f(3))
	println(f(none))
}
