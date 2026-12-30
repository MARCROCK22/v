module m

pub const size = 3

pub struct Box {
pub:
	k int
	v fn (int) int = fn (n int) int {
		f := fn [n] () int {
			return n + size
		}
		return f()
	}
}
