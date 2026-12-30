module mid

pub struct Box[T] {
pub:
	v T
}

pub struct G[A, B] {
pub mut:
	a Box[A]
	b Box[B]
}
