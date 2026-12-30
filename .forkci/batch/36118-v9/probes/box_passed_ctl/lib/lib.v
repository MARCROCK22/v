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

pub fn run[T](v T) string {
	h := Holder{
		a: v
	}
	l := [Anything(v)]
	mut m := []Anything{}
	m << v
	return '${holds(v, v)} ${holds(boxed(v), v)} ${holds(h.a, v)} ${holds(l[0], v)} ${holds(m[0], v)}'
}
