module boxes

import sizes

pub struct Inner {
pub:
	n int
}

pub struct Box {
pub:
	i Inner = Inner{ n: sizes.size }
}
