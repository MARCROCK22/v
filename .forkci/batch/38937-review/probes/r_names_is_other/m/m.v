module m

pub struct Circle {
pub:
	r int = 7
}

pub type Shape = Circle | int

pub struct Box {
pub:
	k int
	v int = [Shape(Circle{}), Shape(1)].filter(it is Circle).len
}
