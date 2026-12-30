module lib

pub struct Ban {
pub:
	reason string
}

pub fn (b Ban) check() string {
	return 'lib'
}

pub interface Anything {}

pub interface Checker {
	check() string
}

pub struct Bound[T] {
pub:
	proto T
}

pub fn (b Bound[T]) check() string {
	return 'bound'
}

pub struct Holder {
pub:
	a Anything
}

pub fn holds[T](a Anything, _ T) bool {
	return a is T
}

pub fn back[T](a Anything, _ T) T {
	return a as T
}

pub fn boxed[T](v T) Anything {
	return v
}

pub fn run[T](v T) []T {
	h := Holder{
		a: v
	}
	l := [Anything(v)]
	mut m := []Anything{}
	m << v
	return [back(v, v), back(boxed(v), v), back(h.a, v), back(l[0], v), back(m[0], v)]
}
