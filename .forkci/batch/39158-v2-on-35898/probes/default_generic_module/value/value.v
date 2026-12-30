module value

pub struct Box[T] {
pub:
	z f64 = 0.5
	v T
}

pub fn get() Box[int] {
	return Box[int]{
		v: 6
	}
}
