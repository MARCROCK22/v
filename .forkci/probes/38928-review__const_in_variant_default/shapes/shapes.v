module shapes

const sizes = [3, 7]!

pub struct Circle {
pub:
	radius int = sizes[1]
}

pub struct Square {}

pub type Shape = Circle | Square

pub struct Item {
pub:
	n     int
	shape Shape = Shape{}
}
