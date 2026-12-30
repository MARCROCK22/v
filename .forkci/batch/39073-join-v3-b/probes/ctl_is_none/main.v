fn next(n int) int {
	return n + 1
}

fn num(o ?int) int {
	return o or { -1 }
}

fn main() {
	f := fn (o ?int) bool {
		if o == none {
			return true
		}
		return false
	}
	println(f(3))
	println(f(none))
}
