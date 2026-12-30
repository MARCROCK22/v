module shapes

pub struct Circle {
pub:
	radius int = 7
}

pub struct Square {}

pub type Shape = Circle | Square

pub struct Item {
pub:
	shape Shape = Shape{}
}
