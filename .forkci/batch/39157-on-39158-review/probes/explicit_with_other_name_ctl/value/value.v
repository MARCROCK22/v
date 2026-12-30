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
