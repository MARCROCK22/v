fn next(n int) int {
	return n + 1
}

fn num(o ?int) int {
	return o or { -1 }
}

fn make(by int) fn (o ?int) int {
	return fn [by] (o ?int) int {
		if o == none {
			return -5
		}
		return o + by
	}
}

fn main() {
	f := make(10)
	println(f(3))
	println(f(none))
}
