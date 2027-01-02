const saved = [1, 2]!

fn main() {
	x := saved
	println(x)
	mut y := saved
	y[0] = 5
	println(y)
	println(saved)
}
