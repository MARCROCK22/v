module mid

import value { Box }

pub fn count[T](b ...Box[T]) int {
	return b.len + b[0].k
}
