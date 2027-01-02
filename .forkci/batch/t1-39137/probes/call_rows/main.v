const saved = pair()

fn pair() [2][2]int {
	return [[1, 2]!, [3, 4]!]!
}

fn main() {
	println(saved)
	println(saved[1])
	println(saved[1][0])
	for r in saved {
		println(r)
	}
}
