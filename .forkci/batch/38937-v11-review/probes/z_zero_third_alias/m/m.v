module m

import dep as d

pub struct Box {
pub:
	k int
	v d.Perm = d.Perm.zero()
}
