module m

pub struct Circle {
pub:
	r int = 7
}

pub type Shape = Circle | int

const shape = Shape(Circle{})

pub struct Box {
pub:
	k int
	v int = match shape {
		Circle { [1].map(it + shape.r)[0] }
		int { 1 }
	}
}
