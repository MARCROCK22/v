module boxes

import sizes

pub struct Box {
pub:
	n int = sizes.check(sizes.maybe) or { sizes.size }
}
