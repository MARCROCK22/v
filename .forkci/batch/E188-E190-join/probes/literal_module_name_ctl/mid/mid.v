module mid

import value

pub fn wrap[T](v T) value.Box[T] {
	return value.Box[T]{
		v: v
	}
}
