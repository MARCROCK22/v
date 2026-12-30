module boxes

import sizes

pub struct Box {
pub:
	a []string = sizes.words.filter(it.len > sizes.size)
}
