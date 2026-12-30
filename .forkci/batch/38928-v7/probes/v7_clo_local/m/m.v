module m

pub const size = 3

pub struct Box {
pub:
	k int
	v fn (int) int = fn (n int) int {
		k := size
		return k + n
	}
}

pub struct Square {}

pub type Shape = Box | Square

pub struct Item {
pub:
	k     int
	shape Shape = Shape{}
	bare  Shape
}
