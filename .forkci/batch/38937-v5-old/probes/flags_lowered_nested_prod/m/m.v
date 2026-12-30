module m

const size = 3

fn twice(n int) int {
	return n * 2
}

pub struct Box {
pub:
	c int = twice(size)
	b []int = [1].map(it + size)
}

pub struct Outer {
pub:
	n   int
	box Box
}
