module value

pub interface Shape {
	area() int
}

pub struct Square {}

pub fn (s Square) area() int {
	return 4
}

pub struct Box[T] {
pub:
	v T
	n Shape
}

pub fn get() Box[int] {
	return Box[int]{
		v: 6
		n: Square{}
	}
}
