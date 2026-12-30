module mid

import value

pub fn take[T](p value.Params[T]) T {
	return p.b.v
}
