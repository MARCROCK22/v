module m

import dep as d

pub struct Box {
pub:
	k int
	v int = int(d.Perm.zero() | d.Perm.w)
}
