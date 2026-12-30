module mid

import value { Box }

pub fn wrap[T](v T) Box[T] {
	return Box[T]{
		v: v
	}
}

pub fn open[T](b Box[T]) T {
	return b.v
}

pub fn all[T](l []Box[T]) int {
	return l.len
}
