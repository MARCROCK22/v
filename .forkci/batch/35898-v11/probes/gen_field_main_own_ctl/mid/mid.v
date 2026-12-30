module mid

import value { Value }

pub struct G[T] {
pub:
	t T
	l []T   = []T{len: 1, init: T{}}
	r Value = Value{}
}
