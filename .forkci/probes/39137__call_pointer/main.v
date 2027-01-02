const saved = pair()

fn pair() [2]int {
	return [1, 2]!
}

fn main() {
	p := &saved
	println(p[1])
	println((*p)[0])
}
