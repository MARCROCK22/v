module m

fn twice(n int) int {
	return n * 2
}

pub struct Box {
pub:
	k int
	v []int = []int{len: 3, init: twice(index)}
}
