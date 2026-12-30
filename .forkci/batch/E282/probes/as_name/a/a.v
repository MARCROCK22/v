module a

import b as c

pub fn make[T](v T) c.Box[T] {
	return c.Box[T]{
		value: v
	}
}
