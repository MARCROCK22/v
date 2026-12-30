fn num(o ?int) int {
	return o or { -1 }
}

fn f(o ?int) {
	if o == none {
		return
	}
	mut y := ?int(o)
	println(num(y))
	y = none
	println(num(y))
}

fn main() {
	f(3)
}
