module shapes

pub struct Circle {
pub:
	xs []int = [1, 2].map(it + 1)
}

pub struct Square {}

pub type Shape = Circle | Square

pub struct Item {
pub mut:
	n     int
	shape Shape = Shape{}
}
