module mid

pub struct A[T] {
pub:
	x T
}

pub type Box[U] = A[U]

pub fn get() Box[int] {
	return A[int]{
		x: 3
	}
}
