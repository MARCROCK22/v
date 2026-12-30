module m

pub const size = 3

pub struct Box {
pub:
	k int
	v fn (int) int = fn (n int) int {
		return match size {
			3 { n }
			else { 0 }
		}
	}
}
