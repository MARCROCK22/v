fn num(o ?int) int {
	return o or { -1 }
}

fn f(n int) {
	y := ?int(n)
	println(num(y))
}

fn main() {
	f(3)
}
