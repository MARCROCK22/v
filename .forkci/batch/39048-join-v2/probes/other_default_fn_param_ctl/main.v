import boxes

fn show(mine fn (int) int) {
	println(boxes.Box{}.n)
	println(mine(1))
}

fn main() {
	show(fn (n int) int {
		return n * 100
	})
}
