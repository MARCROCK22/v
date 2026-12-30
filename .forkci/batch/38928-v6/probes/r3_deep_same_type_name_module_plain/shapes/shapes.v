module shapes

const size = 3

pub struct Style {
pub:
	v int = size
}

pub struct Circle {
pub:
	style Style
}

pub struct Square {}

pub type Shape = Circle | Square

pub struct Item {
pub mut:
	shape Shape = Shape{}
}
