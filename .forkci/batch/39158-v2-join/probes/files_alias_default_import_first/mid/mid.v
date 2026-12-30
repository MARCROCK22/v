module mid

pub struct A[T] {
pub:
	x T
}

pub type Box[T] = A[T]

pub fn text() Box[int] {
	return A[int]{
		x: 3
	}
}
