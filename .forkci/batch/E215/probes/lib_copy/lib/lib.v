module lib

pub struct Bound[T] {
pub:
	proto T
}

pub struct Free {
pub:
	n int
}

pub fn pick[S, T](s S, other T) T {
	if s is Bound[T] {
		b := s
		return b.proto
	}
	return other
}
