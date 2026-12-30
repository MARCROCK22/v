module other

pub struct Box[T] {
pub:
	v T
}

pub fn box() Box[int] {
	return Box[int]{3}
}

pub fn (b Box[T]) twice() T {
	return b.v * b.v
}
