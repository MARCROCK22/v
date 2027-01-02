const saved = pair()

fn pair() [2]int {
	return [1, 2]!
}

fn main() {
	println(2 in saved)
	println(saved.contains(3))
	println(saved.index(2))
}
