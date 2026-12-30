module m

import dep

pub struct Box {
pub:
	k int
	v dep.Perm = dep.Perm.zero()
}
