module m

const size = 3

fn twice(n int) int {
	return n * 2
}

pub struct Box {
pub:
	cb fn () int = fn () int {
		return size
	}
	a [2]int = [2]int{init: size}
	b []int = [1].map(it + size)
	c int = twice(size)
	d int = match size {
		3 { 1 }
		else { 2 }
	}
}
