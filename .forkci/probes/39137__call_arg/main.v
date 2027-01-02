const saved = pair()

fn pair() [2]int {
	return [1, 2]!
}

fn total(p [2]int) int {
	return p[0] + p[1]
}

fn show(p [2]int) {
	println(p)
}

fn show_all(p []int) {
	println(p)
}

fn main() {
	println(total(saved))
	show(saved)
	show_all(saved[..])
}
