module boxes

import sizes

const size = 6

pub fn show() string {
	return '${Box{}.n}'
}

pub struct Box {
pub:
	n int = sizes.twice(size)
}
