module mid

pub struct Box[T] {
pub:
	v T
}

pub struct G[T] {
pub mut:
	v T
	b Box[T]
}
