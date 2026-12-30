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

pub fn is_form[T](v T) string {
	i := Invoker(Bound[T]{
		proto: v
	})
	negated := if i !is Bound[T] { 'other' } else { 'same' }
	return '${i is Bound[T]} ${negated} ${i.invoke()}'
}

pub fn wrap[T](v T) Invoker {
	return Bound[T]{
		proto: v
	}
}

pub fn is_bound[T](i Invoker) bool {
	return i is Bound[T]
}

pub fn content[T](i Invoker, other T) T {
	if i is Bound[T] {
		return i.proto
	}
	return other
}

pub fn both[T](i Invoker, other T) T {
	j := i
	if i is Bound[T] {
		return (j as Bound[T]).proto
	}
	return other
}

pub fn count[T](items []Invoker, _ T) int {
	mut n := 0
	for item in items {
		if item is Bound[T] {
			n++
		}
	}
	return n
}
