module m

pub fn twice(n int) int {
	return n * 2
}

pub const double = twice
pub const again = double

pub struct Box {
pub:
	k int
	cb fn () int = fn () int {
		return 9
	}
	v int = again(2)
}
