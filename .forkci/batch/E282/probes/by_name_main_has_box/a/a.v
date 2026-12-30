module a

import b { Box }

pub fn make[T](v T) Box[T] {
	return Box[T]{
		value: v
	}
}
