module m

pub struct Circle {
pub:
	r int = 7
	q int = 8
}

const count = 2

pub struct Box {
pub:
	k int
	cb fn () int = fn () int {
		return 9
	}
	v []Circle = []Circle{len: count, cap: 9}
}
