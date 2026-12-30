import boxes

fn grow(n int) int {
	return n * 100
}

fn main() {
	println(boxes.Box{}.n)
	println(grow(1))
}
