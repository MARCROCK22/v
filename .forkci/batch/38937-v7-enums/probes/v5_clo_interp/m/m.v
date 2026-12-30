module m

pub const size = 3

pub struct Box {
pub:
	k int
	v fn (int) string = fn (n int) string {
		return '${size} ${n}'
	}
}
