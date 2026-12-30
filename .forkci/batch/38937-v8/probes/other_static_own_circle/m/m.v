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

pub struct Box1 {
pub:
	v fn (int) int = fn (n int) int {
		return Circle.unit().r
	}
}

pub struct Box2 {
pub:
	v fn (int) int = fn (n int) int {
		return Circle.unit().r
	}
}

pub struct Box3 {
pub:
	v fn (int) int = fn (n int) int {
		return Circle.unit().r
	}
}

pub struct Box4 {
pub:
	v fn (int) int = fn (n int) int {
		return Circle.unit().r
	}
}
