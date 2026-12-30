const saved = [1, 2]!

fn main() {
	x := saved[..].clone()
	println(x)
	mut y := []int{}
	y << saved[..]
	println(y)
}
