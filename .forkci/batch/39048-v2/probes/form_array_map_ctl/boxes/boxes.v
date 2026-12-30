module boxes

import sizes

pub struct Box {
pub:
	a []int = sizes.words.map(it.len)
}
