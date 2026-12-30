module mid

import value { Box }

pub fn wrap[T](v T) Box[T] {
	return Box[T]{
		v: v
	}
}
