module m

import dep as d

pub struct Box {
pub:
	k int
	f fn () int = fn () int {
		return 4
	}
	v d.Perm = d.Perm.zero()
}
