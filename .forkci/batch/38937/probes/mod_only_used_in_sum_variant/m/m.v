module m

fn hidden() int {
	return 7
}

pub struct Circle {
pub:
	r int = hidden()
}

pub type Shape = Circle | int

fn pick(s Shape) Shape {
	return s
}

pub struct Box {
pub:
	s Shape = pick(Shape{})
}
