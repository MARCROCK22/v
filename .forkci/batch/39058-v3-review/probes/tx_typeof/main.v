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
	f := fn (o ?int) {
		if o == none {
			return
		}
		println(typeof(o).name)
	}
	f(3)
}
