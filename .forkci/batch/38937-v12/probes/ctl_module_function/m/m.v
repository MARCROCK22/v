module m

import dep

pub struct Box {
pub:
	v int = dep.from(2) + dep.zero()
}
