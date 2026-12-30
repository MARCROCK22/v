module m

pub struct Circle {
pub:
	r int = 7
	q int = 8
}

pub struct Box {
pub:
	k int
	v [][2]Circle = [][2]Circle{len: 2}
}
