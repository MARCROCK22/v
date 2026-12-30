fn num(o ?int) int {
	return o or { -1 }
}

fn f(o ?int) {
	if o != none {
		println(num(?int(o)))
	}
}

fn main() {
	f(3)
}
