import boxes

fn show(add_ten fn (int) int) {
	println(boxes.Box{}.n)
	println(add_ten(1))
}

fn main() {
	show(fn (n int) int {
		return n * 100
	})
}
