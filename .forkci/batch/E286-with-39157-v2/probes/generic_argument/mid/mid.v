module mid

pub struct Box[T] {
pub:
	v T
}

pub struct G[T] {
pub mut:
	b Box[T]
}

pub fn read[T](g G[T]) T {
	return g.b.v
}
