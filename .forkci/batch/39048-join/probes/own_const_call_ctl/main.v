import boxes


fn main() {
	mine := fn (n int) int {
		return n * 100
	}
	println(boxes.Box{}.n)
	println(mine(1))
}
