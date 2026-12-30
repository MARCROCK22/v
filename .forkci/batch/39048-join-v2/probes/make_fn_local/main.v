import boxes


fn main() {
	sizes := fn (n int) int {
		return n
	}
	println(boxes.Box{}.n)
	println(sizes(5))
}
