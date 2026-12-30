module lib

pub interface Form {
	name() string
}

pub fn f[T](a T) int {
	s := a.shape()
	return s.area()
}
