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

pub fn as_it[S, T](s S, other T) T {
	b := s as Bound[?T]
	_ = other
	return b.proto or { return other }
}
