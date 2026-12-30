import boxes


fn main() {
	add_ten := fn (n int) int {
		return n * 100
	}
	println(boxes.Box{}.n)
	println(add_ten(1))
}
