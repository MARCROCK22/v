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
	match s {
		Bound[Bound[T]] {
			b := s
			return b.proto.proto
		}
		else {
			return other
		}
	}
}
