module other

pub struct Box[T] {
pub:
	v T
}

pub fn box() Box[int] {
	return Box[int]{3}
}
