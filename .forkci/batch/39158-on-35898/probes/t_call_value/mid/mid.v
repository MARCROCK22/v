module mid

import value { Value }

pub struct G[T] {
pub:
	t T = zero[T]()
}

pub fn zero[T]() T {
	return T{}
}

pub fn text(v Value) string {
	return value.name(v)
}
