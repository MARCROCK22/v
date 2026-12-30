module m

pub fn twice(n int) int {
	return n * 2
}

pub const double = twice

pub struct Box {
pub:
	k int
	v int = double(double(2))
}
