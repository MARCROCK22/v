module m

pub const size = 3

pub struct Box {
pub:
	k int
	v fn (int) string = fn (n int) string {
		return '${size} ${n}'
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
