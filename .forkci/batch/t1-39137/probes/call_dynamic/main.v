const saved = pair()

fn pair() [2]int {
	return [1, 2]!
}

fn main() {
	x := saved[..].clone()
	println(x)
	mut y := []int{}
	y << saved[..]
	println(y)
}
