const saved = pair()

fn pair() [2][]int {
	return [[1], [2, 3]]!
}

fn main() {
	println(saved)
	println(saved[1])
	for r in saved {
		println(r.len)
	}
}
