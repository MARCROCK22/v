module m

pub type Shape = Circle | int

pub struct Circle {
pub:
	r int = 7
}

pub interface Animal {
	r int
}

pub struct Box {
pub:
	k int
	v int = Shape(1).type_idx()
}

pub fn idx() int {
	return Shape(1).type_idx()
}

pub fn idx_circle() int {
	return Shape(Circle{}).type_idx()
}
