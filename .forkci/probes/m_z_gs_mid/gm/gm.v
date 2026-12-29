module gm

import value { Value, Real }

pub struct Gs[T] {
pub:
	t T
	v Value = Value{}
	r Real = Real{}
}
