module mid

import value { Value }

pub struct G[T] {
pub:
	n int = [T('a'), T('b')].len
}

pub fn text(v Value) string {
	return value.name(v)
}
