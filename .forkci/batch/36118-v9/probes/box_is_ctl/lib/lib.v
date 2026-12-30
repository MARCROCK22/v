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

pub fn kinds[T](v T) string {
	a := Anything(v)
	return '${a is T} ${a is Ban} ${a !is T}'
}

pub fn read[T](v T) T {
	a := Anything(v)
	if a is T {
		return a
	}
	return T{}
}

pub fn name[T](v T) string {
	a := Anything(v)
	return a.type_name()
}
