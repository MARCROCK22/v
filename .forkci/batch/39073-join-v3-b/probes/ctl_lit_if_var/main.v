fn next(n int) int {
	return n + 1
}

fn num(o ?int) int {
	return o or { -1 }
}

fn main() {
	f := fn (o ?int) int {
		if o == none {
			return -5
		}
		if v := o {
			return v + 1
		}
		return 0
	}
	println(f(3))
	println(f(none))
}
