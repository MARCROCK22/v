module other

pub struct Case[T] {
pub:
	a T
}

pub fn f() int {
	return Case[int]{}.a
}
