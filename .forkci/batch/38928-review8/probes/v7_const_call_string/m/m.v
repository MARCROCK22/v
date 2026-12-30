module m

pub fn twice(n int) int {
	return n * 2
}

pub const double = twice

pub struct Box {
pub:
	k int
	v int = double(2)
}

pub struct Square {}

pub type Shape = Box | Square

pub struct Item {
pub:
	k     int
	shape Shape = Shape{}
	bare  Shape
}
