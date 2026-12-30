module mid

pub struct Box[T] {
pub:
	v T
}

pub struct G[T] {
pub mut:
	b Box[T]
}

pub struct H[T] {
pub:
	g G[T]
}
