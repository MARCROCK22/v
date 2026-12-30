module main

const size = 3

pub struct Box {
pub:
	k int
	v fn (int) int = fn (n int) int {
		return n + size
	}
	w []int = [1].map(it + size)
	x int = size
}



fn main() {
	b := Box{}
	println("${b.v(2)} ${b.w} ${b.x}")
}
