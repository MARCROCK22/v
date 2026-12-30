import boxes


fn main() {
	grow := fn (n int) int {
		return n * 100
	}
	println(boxes.Box{}.n)
	println(grow(1))
}
