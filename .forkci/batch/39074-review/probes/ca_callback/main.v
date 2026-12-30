type Cb = fn (int) int

fn next(n int) int {
	return n + 1
}

fn main() {
	f := fn (mut a ?Cb) int {
		h := fn [a] () int {
			g := a or { return -1 }
			return g(3)
		}
		return h()
	}
	mut p := ?Cb(Cb(next))
	println(f(mut p))
	p = none
	println(f(mut p))
}
