module m

pub struct Circle {
pub:
	r int = 7
	q int = 8
}

pub struct Box {
pub:
	k int
	cb fn () int = fn () int {
		return 9
	}
	v []Circle = []Circle{len: 2, init: Circle{ r: index }}
}
