module m

const size = 3

pub struct Circle {
pub:
	q int = size
}

pub struct Box {
pub mut:
	k int
	v []Circle = []Circle{len: 2}
}
