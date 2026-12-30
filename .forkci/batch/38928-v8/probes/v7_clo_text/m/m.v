module m

pub const name = 'box'

pub struct Box {
pub:
	k int
	v fn (int) string = fn (n int) string {
		return name + n.str()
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
