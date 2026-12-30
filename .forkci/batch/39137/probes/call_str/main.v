const saved = pair()

fn pair() [2]int {
	return [1, 2]!
}

fn main() {
	println(saved.str())
	s := saved.str()
	println(s)
}
