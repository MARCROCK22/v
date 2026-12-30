module m

pub struct Circle {
pub:
	r int = 7
}

pub interface HasArea {
	area() int
}

pub fn (c Circle) area() int {
	return c.r
}

pub struct Box {
pub:
	k int
	v []int = [1].map(HasArea(Circle{}).area() + it)
}
