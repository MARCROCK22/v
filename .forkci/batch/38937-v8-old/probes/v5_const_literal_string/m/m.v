module m

pub const size = 3
pub const inc = fn (n int) int {
	return n + size
}

pub struct Box {
pub:
	k int
	cb fn () int = fn () int {
		return 9
	}
	v int = inc(2)
}
