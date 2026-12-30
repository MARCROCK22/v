module m

pub const name = 'box'

pub struct Box {
pub:
	k int
	v fn (int) string = fn (n int) string {
		return name + n.str()
	}
}
