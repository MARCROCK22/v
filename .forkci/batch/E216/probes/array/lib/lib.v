module lib

pub struct Bound[T] {
pub:
	proto T
}

pub struct Free {
pub:
	n int
}

pub fn pick[S, T](s S, _ T) T {
	b := s as []Bound[T]
	return b[0].proto
}
