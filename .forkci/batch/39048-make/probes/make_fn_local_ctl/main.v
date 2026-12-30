import boxes


fn main() {
	mine := fn (n int) int {
		return n
	}
	println(boxes.Box{}.n)
	println(mine(5))
}
