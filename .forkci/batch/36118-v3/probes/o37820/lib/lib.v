module lib

pub struct Loop {
pub:
	reason string
}

pub struct Maker[T] {
pub:
	make fn () T = unsafe { nil }
	list fn () []T = unsafe { nil }
	opt  fn () ?T = unsafe { nil }
}

pub fn direct[T](m Maker[T]) T {
	return m.make()
}

pub fn local[T](m Maker[T]) T {
	x := m.make()
	return x
}

pub fn first[T](m Maker[T]) T {
	x := m.list()
	return x[0]
}

pub fn value[T](m Maker[T]) T {
	f := m.make
	x := f()
	return x
}
