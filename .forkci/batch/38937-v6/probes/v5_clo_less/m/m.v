module m

pub const size = 3

pub struct Box {
pub:
	k int
	v fn (int) bool = fn (n int) bool {
		return size < n
	}
}
