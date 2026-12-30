module m

pub struct Circle {
pub:
	r int = 7
	q int = 8
}

pub struct Box {
pub:
	k int
	v int = []Circle{len: 2}[1].q
}
