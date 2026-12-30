fn yes() bool {
	return true
}



fn main() {
	x := if yes() { fn (n int) int { return n + 1 } } else { fn (n int) int { return n - 1 } }
	println(x(5))
}
