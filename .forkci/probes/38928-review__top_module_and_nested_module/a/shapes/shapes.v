module shapes

pub struct Circle {
pub:
	radius int = 9
}

pub struct Square {}

pub type Shape = Circle | Square
