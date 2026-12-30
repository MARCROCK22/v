module mid

import value { Box }

pub struct G[T] {
pub:
	b Box[T]
}

pub struct W[T] {
pub:
	v T
}

pub fn same[T](x T) T {
	return x
}

pub fn list[T](x T) []T {
	return [x]
}

pub fn opt[T](x T) ?T {
	return x
}

pub fn wrap[T](x T) W[T] {
	return W[T]{ v: x }
}
