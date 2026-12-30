module m

pub struct Circle {
pub:
	r int = 7
}

pub fn Circle.unit() Circle {
	return Circle{
		r: 1
	}
}

pub fn radius() int {
	return Circle.unit().r
}
