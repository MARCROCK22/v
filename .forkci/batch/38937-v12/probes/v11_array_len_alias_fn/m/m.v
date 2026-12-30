module m

pub struct Circle {
pub:
	r int = 7
	q int = 8
}

pub type Ring = Circle

pub struct Box {
pub:
	k int
	cb fn () int = fn () int {
		return 9
	}
	v []Ring = []Ring{len: 2}
}
