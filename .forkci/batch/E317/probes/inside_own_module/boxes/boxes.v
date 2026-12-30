module boxes

import sizes

const a = 6

pub fn show() string {
	return '${Box{}.n}'
}

pub struct Box {
pub:
	n int = sizes.twice(a)
}
