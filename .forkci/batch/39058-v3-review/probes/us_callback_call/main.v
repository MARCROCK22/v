type Cb = fn (int) int

fn next(n int) int {
	return n + 1
}

fn main() {
	f := fn (o ?Cb) int {
		if o == none {
			return -5
		}
		return o(3)
	}
	println(f(Cb(next)))
	println(f(none))
}
