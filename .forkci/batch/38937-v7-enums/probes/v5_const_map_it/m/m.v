module m

pub fn twice(n int) int {
	return n * 2
}

pub const double = twice

pub struct Box {
pub:
	k int
	v []int = [1, 2].map(double(it))
}
