module mid

import value { Value }

pub struct G[T] {
pub:
	b bool = first_is_bool[T]()
}

pub fn first_is_bool[T]() bool {
	x := T{}
	return x is bool
}

pub fn text(v Value) string {
	return value.name(v)
}
