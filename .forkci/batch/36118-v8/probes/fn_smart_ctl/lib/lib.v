module lib

pub struct Ban {
pub:
	reason string
}

pub struct Bound[T] {
pub:
	proto T
}

pub struct Free {
pub:
	n int
}

pub interface Any {}

pub fn call[S, T](s S, v T) T {
	if s is Bound[fn (T) T] {
		return s.proto(v)
	}
	return v
}
