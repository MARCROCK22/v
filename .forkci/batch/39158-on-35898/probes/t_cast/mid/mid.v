module mid

import value { Value }

pub struct G[T] {
pub:
	t T = T('x')
}

pub fn text(v Value) string {
	return value.name(v)
}
