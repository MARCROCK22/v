module value

pub enum Color {
	green
	red
}

pub struct Box[T] {
pub:
	v T
	n Color
}

pub fn get() Box[int] {
	return Box[int]{
		v: 6
		n: .red
	}
}
