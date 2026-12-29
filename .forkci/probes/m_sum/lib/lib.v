module lib

pub struct Ban {
pub:
	reason string
}

pub struct Box[T] {
pub:
	v T
}

pub type Either[T] = Box[T] | int
pub type Raw[T] = T | int
pub type Mix[T] = Ban | Box[T] | Box[Ban]

pub fn either[T](v T) string {
	s := Either[T](Box[T]{
		v: v
	})
	m := match s {
		Box[T] { 'm' }
		int { 'i' }
	}
	if s is Box[T] {
		w := s.v
		_ = w
	}
	b := s as Box[T]
	_ = b
	return '${s is Box[T]} ${m} ${s !is Box[T]} ${s is int}'
}

pub fn raw[T](v T) string {
	s := Raw[T](v)
	m := match s {
		T { 'm' }
		int { 'i' }
	}
	b := s as T
	_ = b
	return '${s is T} ${m} ${s !is T} ${s is int}'
}
