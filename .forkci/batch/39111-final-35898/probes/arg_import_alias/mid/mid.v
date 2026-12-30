module mid

import value as v

pub struct Pair[A, B] {
pub:
	a A
	b B
}

pub struct Item {
pub:
	id int
}

pub struct G[T] {
pub:
	p Pair[T, v.Thing]
}
