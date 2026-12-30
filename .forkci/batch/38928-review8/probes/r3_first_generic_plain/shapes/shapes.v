module shapes

const size = 3

pub struct Box[T] {
pub:
	v T
}

pub struct Square {}

pub type Shape = Box[int] | Square

pub struct Item {
pub mut:
	shape Shape = Shape{}
}
