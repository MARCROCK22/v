module lib

pub struct Ban {
pub:
	reason string
}

pub struct Box[T] {
pub:
	v T
}

pub type Raw[T] = T | int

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
