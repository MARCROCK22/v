module mid

import value

pub fn wrap[T](v T) value.Box[T] {
	return value.Box[T]{
		v: v
	}
}

pub fn open[T](b value.Box[T]) T {
	return b.v
}

pub fn all[T](l []value.Box[T]) int {
	return l.len
}
