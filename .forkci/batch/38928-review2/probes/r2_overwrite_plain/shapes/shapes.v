module shapes

pub struct Circle {
pub:
	n int = 7
}

pub struct Square {}

pub type Shape = Circle | Square

pub struct Item {
pub mut:
	n     int
	shape Shape = Shape{}
}
