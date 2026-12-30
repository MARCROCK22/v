const saved = pair()

fn pair() [2]int {
	return [1, 2]!
}

fn main() {
	x := saved
	println(x)
	mut y := saved
	y[0] = 5
	println(y)
	println(saved)
}
