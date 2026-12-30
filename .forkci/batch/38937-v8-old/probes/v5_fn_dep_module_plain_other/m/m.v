module m

import dep

pub struct Box {
pub:
	k int
	cb fn () int = fn () int {
		return 9
	}
	v dep.Level = dep.Level.high
}
