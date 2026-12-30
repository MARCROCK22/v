module mid

pub struct A[T] {
pub:
	x T
}

pub type Box[T] = A[T]

pub fn get() Box[int] {
	return A[int]{
		x: 3
	}
}

pub struct G[T] {
pub:
	b Box[T]
}
