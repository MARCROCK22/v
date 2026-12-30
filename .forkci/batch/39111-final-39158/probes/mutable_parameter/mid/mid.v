module mid

import value { Box }

pub fn set[T](mut b Box[T], v T) {
	b.v = v
}
