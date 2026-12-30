fn next(n int) int {
	return n + 1
}

fn num(o ?int) int {
	return o or { -1 }
}

fn main() {
	o := ?int(3)
	f := fn [o] () int {
		if o == none {
			return -5
		}
		return o or { 0 }
	}
	println(f())
	n := o or { 0 }
	println(n)
}
