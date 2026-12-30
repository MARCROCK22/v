module mid

import value { Box }

pub fn deep[T](b Box[Box[T]]) T {
	return b.v.v
}
