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

pub fn own() int {
	return Box[int]{ v: 1 }.k
}

pub fn list[T](x T) []T {
	return [x]
}

pub fn opt[T](x T) ?T {
	return x
}

pub fn res[T](x T) !T {
	return x
}

pub fn fixed[T](x T) [2]T {
	return [x, x]!
}

pub fn by_name[T](x T) map[string]T {
	return {
		'a': x
	}
}

pub fn two[T](x T) (T, int) {
	return x, 1
}

pub fn wrap[T](x T) W[T] {
	return W[T]{ v: x }
}

pub fn call[T](x T, f fn (T) int) int {
	return f(x)
}

pub fn text[T](x T) string {
	return T.name
}
