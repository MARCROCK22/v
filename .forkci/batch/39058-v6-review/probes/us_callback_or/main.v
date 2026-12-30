type Cb = fn (int) int

fn next(n int) int {
	return n + 1
}

fn main() {
	f := fn (o ?Cb) int {
		if o == none {
			return -5
		}
		h := o or { next }
		return h(3)
	}
	println(f(Cb(next)))
	println(f(none))
}
