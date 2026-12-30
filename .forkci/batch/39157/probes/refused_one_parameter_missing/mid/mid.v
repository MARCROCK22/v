module mid

pub struct Box[T] {
pub:
	v T
}

pub struct G[A, B] {
pub:
	a Box[A]
	b Box[B]
}
