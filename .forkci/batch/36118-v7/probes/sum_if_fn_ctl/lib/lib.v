module lib

pub struct Ban {
pub:
	reason string
}

pub fn (b Ban) check() string {
	return 'lib check'
}

pub struct Bound[T] {
pub:
	proto T
}

pub struct Free {
pub:
	n int
}

pub fn if_it[S, T](s S, other T) T {
	if s is Bound[fn (T) T] {
		b := s
		return b.proto(other)
	}
	return other
}
