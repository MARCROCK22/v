fn next(n int) int {
	return n + 1
}

fn num(o ?int) int {
	return o or { -1 }
}

fn main() {
	f := fn (o ?int) ?int {
		if o == none {
			return none
		}
		n := o?
		return n + 1
	}
	println(f(3) or { 0 })
	println(f(none) or { 0 })
}
