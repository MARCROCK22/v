module m

pub const size = 3
pub fn find(n int) ?int {
	return if n > 0 { n } else { none }
}

pub struct Box {
pub:
	k int
	v fn (int) int = fn (n int) int {
		return find(0) or { size + n }
	}
}
