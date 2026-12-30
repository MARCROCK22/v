module shapes

pub struct Circle {
pub:
	s string = '${[1, 2]}'
}

pub struct Square {}

pub type Shape = Circle | Square

pub struct Item {
pub mut:
	n     int
	shape Shape = Shape{}
}
