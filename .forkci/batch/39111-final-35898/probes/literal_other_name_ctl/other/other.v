module other

pub struct Crate[T] {
pub:
	a T
}

pub fn f() int {
	return Crate[int]{}.a
}
