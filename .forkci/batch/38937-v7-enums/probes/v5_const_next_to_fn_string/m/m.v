module m

pub fn twice(n int) int {
	return n * 2
}

pub const double = twice

pub struct Box {
pub:
	k int
	cb fn () int = fn () int {
		return 9
	}
	v int = double(2)
}
