module mid

pub struct Box[T] {
pub:
	v T
}

pub interface Reader[T] {
	get() Box[T]
}

pub struct A {
pub:
	x int
}

pub fn (a A) get() Box[int] {
	return Box[int]{
		v: a.x
	}
}

pub fn read[T](r Reader[T]) T {
	return r.get().v
}

pub fn run() int {
	return read(A{ x: 3 })
}
