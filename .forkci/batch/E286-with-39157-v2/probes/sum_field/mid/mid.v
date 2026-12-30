module mid

pub struct Box[T] {
pub:
	v T
}

pub struct G[T] {
pub mut:
	b Either[T]
}

pub struct Nothing[T] {}

pub type Either[T] = Box[T] | Nothing[T]
