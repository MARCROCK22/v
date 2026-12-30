module m

import dep { Perm }

pub struct Box {
pub:
	k int
	v Perm = Perm.zero()
}
