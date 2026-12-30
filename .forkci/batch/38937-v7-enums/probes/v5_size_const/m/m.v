module m

pub const size = [1, 2, 3]!

pub struct Box {
pub:
	k int
	cb fn () int = fn () int {
		return 9
	}
	v int = int(sizeof(size)) / int(sizeof(int))
}
