module value

pub struct Box[T] {
pub:
	v T
	n []int
}

pub fn get() Box[int] {
	return Box[int]{
		v: 6
		n: [1, 2, 3]
	}
}
