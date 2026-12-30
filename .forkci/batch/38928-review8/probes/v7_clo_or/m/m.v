module m

pub const size = 3
pub fn find(n int) ?int {
	return if n > 0 { n } else { none }
}

pub struct Box {
pub:
	k int
	v fn (int) int = fn (n int) int {
		return find(0) or { size + n }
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
