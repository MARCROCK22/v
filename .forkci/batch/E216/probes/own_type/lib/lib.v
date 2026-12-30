module lib

pub struct Mark {}

pub struct Pair[T, U] {
pub:
	left  T
	right U
}

pub struct Bound[T] {
pub:
	proto T
}

pub struct Free {
pub:
	n int
}

pub fn pick[S, T](s S, _ T) T {
	b := s as Pair[T, Mark]
	return b.left
}
