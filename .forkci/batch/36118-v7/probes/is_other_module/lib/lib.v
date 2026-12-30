module lib

pub struct Ban {
pub:
	reason string
}

pub fn (b Ban) check() string {
	return 'lib ${b.reason}'
}

pub enum Mode {
	x
	y
}

pub fn (m Mode) check() string {
	return 'lib mode'
}

pub type Label = Ban

pub struct Crate[T] {
pub:
	content T
}

pub fn (c Crate[T]) check() string {
	return 'lib crate'
}

pub interface Invoker {
	invoke() string
}

pub interface Guard {
	check() string
}

pub struct Bound[T] {
pub:
	proto T
}

pub fn (b Bound[T]) invoke() string {
	return 'invoked'
}
