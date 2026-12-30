module m

pub struct Path {
pub:
	n []int = [1, 2].map(it + 1)
}

pub struct Box {
pub:
	k int
	v []Path = []Path{len: 2}
}
