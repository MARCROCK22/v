module m

import dep { Level }

pub struct Box {
pub:
	k int
	cb fn () int = fn () int {
		return 9
	}
	v int = int(Level.high)
}
