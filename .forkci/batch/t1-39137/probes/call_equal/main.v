const saved = pair()

fn pair() [2]int {
	return [1, 2]!
}

fn main() {
	println(saved == [1, 2]!)
	x := [1, 3]!
	println(saved == x)
	println(x != saved)
}
