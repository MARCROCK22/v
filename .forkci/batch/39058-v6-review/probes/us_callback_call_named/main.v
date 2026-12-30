type Cb = fn (int) int

fn next(n int) int {
	return n + 1
}

fn main() {
	println(f(Cb(next)))
	println(f(none))
}

fn f(o ?Cb) int {
	if o == none {
		return -5
	}
	return o(3)
}
