module m

pub struct Circle {
pub:
	r int = 7
}

pub struct Box {
pub:
	k int
	v bool = Circle{} in [Circle{}]
}
