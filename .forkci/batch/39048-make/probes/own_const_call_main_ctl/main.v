import boxes

fn mine(n int) int {
	return n * 100
}

fn main() {
	println(boxes.Box{}.n)
	println(mine(1))
}
