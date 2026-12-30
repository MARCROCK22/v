module shapes

pub struct Width {
pub:
	n int
}

pub struct Box[T] {
pub:
	v T
}

pub fn pack(n int) Box[Width] {
	return Box[Width]{Width{n}}
}
