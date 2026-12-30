module shapes

pub const size = 2

pub struct Box[T] {
pub:
	value T
}

pub struct Row {
pub:
	boxes [2]Box[int]
}

pub fn make() [2]Box[int] {
	return [2]Box[int]{init: Box[int]{index}}
}

pub fn row() Row {
	return Row{
		boxes: [2]Box[int]{init: Box[int]{index + 1}}
	}
}
