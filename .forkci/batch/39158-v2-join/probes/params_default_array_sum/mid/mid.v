module mid

pub struct A[T] {
pub:
	x T
}

pub type Box[U] = A[U] | string

pub fn text() Box[int] {
	return 'text'
}
