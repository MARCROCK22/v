module m

pub struct Circle {
pub:
	r int = 7
	q int = 8
}

const count = 2

pub struct Box {
pub:
	k int
	v []Circle = []Circle{len: count, cap: 9}
}
