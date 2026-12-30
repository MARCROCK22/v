module m

pub struct Circle {
pub:
	r int = 7
	q int = 8
}

pub struct Shelf {
pub:
	list []Circle
}

pub struct Box {
pub:
	k int
	v Shelf = Shelf{ list: []Circle{len: 2} }
}
