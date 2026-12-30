module mid

import value { Value }

pub struct G[T] {
pub:
	size int = sizeof(T)
	name string = T.name
	tname string = typeof[T]().name
}

pub fn text(v Value) string {
	return value.name(v)
}
