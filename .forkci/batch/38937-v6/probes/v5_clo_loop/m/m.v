module m

pub const size = 3

pub struct Box {
pub:
	k int
	v fn (int) int = fn (n int) int {
		mut t := n
		for i in 0 .. size {
			t += i
		}
		return t
	}
}
