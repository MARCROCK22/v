module shapes

fn unused_elsewhere() int {
	return 7
}

pub struct Inner {
pub:
	radius int = unused_elsewhere()
}

pub struct Circle {
pub:
	inner Inner
}

pub struct Square {}

pub type Shape = Circle | Square

pub struct Item {
pub:
	n     int
	shape Shape = Shape{}
}
