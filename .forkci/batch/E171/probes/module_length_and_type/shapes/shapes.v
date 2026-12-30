module shapes

pub const size = 2

pub struct Box[T] {
pub:
	value T
}

pub struct Row {
pub:
	boxes [size]Box[int]
}

pub fn make() [size]Box[int] {
	return [size]Box[int]{init: Box[int]{index}}
}

pub fn row() Row {
	return Row{
		boxes: [size]Box[int]{init: Box[int]{index + 1}}
	}
}
