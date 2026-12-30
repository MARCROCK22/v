module a

import x.b

pub fn make[T](v T) b.Box[T] {
	return b.Box[T]{
		value: v
	}
}
