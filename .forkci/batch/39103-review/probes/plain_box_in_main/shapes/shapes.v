@[generated]
module shapes

pub struct width {
pub:
	n int
}

pub struct Box[T] {
pub:
	v T
}

pub fn pack(n int) Box[width] {
	return Box[width]{width{n}}
}
