module value

pub struct Box[T] {
pub:
	v T
}

pub fn new(v int) Box[int] {
	return Box[int]{
		v: v
	}
}

pub struct Params[T] {
pub:
	b Box[T]
}

pub fn take[T](p Params[T]) T {
	return p.b.v
}
