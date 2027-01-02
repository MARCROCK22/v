const saved = pair()

fn pair() [2]int {
	return [1, 2]!
}

fn main() {
	println(saved[..1])
	x := saved[1..]
	println(x)
	println(x.len)
}
