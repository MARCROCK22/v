module m

const size = 3
const items = [1, 2]

pub struct Box {
pub:
	k int
	v []int = items.map(it + size)
}

pub fn make() Box {
	return Box{}
}
