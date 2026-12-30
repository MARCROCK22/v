fn num(o ?int) int {
	return o or { -1 }
}

fn f(o ?int) {
	y := ?int(o)
	println(num(y))
}

fn main() {
	f(3)
	f(none)
}
