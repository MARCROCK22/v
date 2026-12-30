module mid

import lib

pub fn f[T](a T, b T) T {
	c := a + b
	return c - a
}

pub fn name() string {
	return lib.Point{ name: 'n' }.name
}
