module m

pub const nums = [4, 5]

pub struct Box {
pub:
	k int
	v fn (int) int = fn (n int) int {
		return nums.len + n
	}
}
