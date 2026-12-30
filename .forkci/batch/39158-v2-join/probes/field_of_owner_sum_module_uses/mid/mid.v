module mid

pub struct A[T] {
pub:
	x T
}

pub type Box[T] = A[T] | string

pub fn text() Box[int] {
	return 'text'
}

pub struct G[T] {
pub:
	b Box[T]
}
