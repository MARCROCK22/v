fn next(n int) int {
	return n + 1
}

fn num(o ?int) int {
	return o or { -1 }
}

const calc = fn (o ?int) int {
	if o == none {
		return -5
	}
	return o + 1
}

fn main() {
	println(calc(3))
	println(calc(none))
}
