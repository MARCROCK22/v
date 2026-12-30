module mid

import lib

pub fn g[T](a T, b T) T {
	c := b + b
	return lib.f(a, c)
}
