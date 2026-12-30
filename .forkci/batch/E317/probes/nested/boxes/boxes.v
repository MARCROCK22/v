module boxes

import sizes

const a = 6

pub struct Box {
pub:
	n int = sizes.twice(sizes.twice(a) + 1)
}
