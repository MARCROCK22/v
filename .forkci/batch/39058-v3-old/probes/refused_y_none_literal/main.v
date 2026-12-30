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
		mut y := o
		y = none
		return num(y)
	}
	println(f(3))
}
