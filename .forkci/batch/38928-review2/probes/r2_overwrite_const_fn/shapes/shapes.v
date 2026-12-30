module shapes

fn twice(n int) int {
	return n * 2
}

const double = twice

pub struct Circle {
pub:
	n int = double(2)
}

pub struct Square {}

pub type Shape = Circle | Square

pub struct Item {
pub mut:
	n     int
	shape Shape = Shape{}
}
