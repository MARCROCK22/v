module m

pub struct Path {
pub:
	n []int = [1, 2].map(it + 1)
}

pub struct Box {
pub:
	k int
	cb fn () int = fn () int {
		return 9
	}
	v []Path = []Path{len: 2}
}
