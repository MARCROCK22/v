module mid

pub struct Box[T] {
pub:
	v T
}

pub struct G[T] {
pub mut:
	b Boxed[T]
}

pub type Boxed[T] = Box[T]
