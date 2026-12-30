module m

pub fn twice(n int) int {
	return n * 2
}

pub struct Box {
pub:
	k int
	v fn (int) int = fn (n int) int {
		f := twice
		return f(n)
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
