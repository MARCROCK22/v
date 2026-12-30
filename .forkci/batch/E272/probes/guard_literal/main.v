fn num(o ?int) int {
	return o or { -1 }
}

fn main() {
	f := fn (o ?int) {
		if o == none {
			return
		}
		y := ?int(o)
		println(num(y))
	}
	f(3)
}
