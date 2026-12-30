module mid

import value { Value }

pub struct G[T] {
pub:
	b bool = T(true) is bool
}

pub fn text(v Value) string {
	return value.name(v)
}
