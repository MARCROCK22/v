module boxes

import sizes

const size = 6

pub struct Box {
pub:
	n int = sizes.twice(sizes.twice(size) + 1)
}
