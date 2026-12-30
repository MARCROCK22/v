module shapes

const size = 3

pub struct Box[T] {
pub:
	v T
	n int = size
}

pub struct Square {}

pub type Shape = Box[int] | Square

pub struct Item {
pub mut:
	shape Shape = Shape{}
}
