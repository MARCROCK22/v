module m

import dep as d

pub struct Box {
pub:
	k int
	cb fn () int = fn () int {
		return 9
	}
	v int = int(d.Level.high)
}
