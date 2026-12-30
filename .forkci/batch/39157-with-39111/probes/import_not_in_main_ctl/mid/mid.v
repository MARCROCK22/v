module mid

import value

pub struct G[T] {
pub:
	b value.Box[T]
}

pub fn one() value.Box[int] {
	return value.new(3)
}
