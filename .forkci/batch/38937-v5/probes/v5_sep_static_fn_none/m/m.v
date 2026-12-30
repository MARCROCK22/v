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

pub struct Box {
pub:
	k int
	cb fn () int = fn () int {
		return 9
	}
	v Circle = Circle.unit()
}
