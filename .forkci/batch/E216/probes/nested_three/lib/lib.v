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
	b := s as Bound[Bound[Bound[T]]]
	return b.proto.proto.proto
}
