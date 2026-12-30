module m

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
