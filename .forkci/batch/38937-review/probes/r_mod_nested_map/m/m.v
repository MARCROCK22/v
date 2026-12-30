module m

pub struct Box {
pub:
	k int
	v [][]int = [[1, 2], [3]].map(it.map(it + 1))
}
