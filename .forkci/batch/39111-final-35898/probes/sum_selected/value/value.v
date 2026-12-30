module value

pub struct A[T] {
pub:
	x T
}

pub type Box[T] = A[T] | string
