module mid

import value { Value }

pub struct G[T] {
pub:
	l []T = []T{len: 2, init: T{}}
}

pub fn text(v Value) string {
	return value.name(v)
}
