module m

pub struct Circle {
pub:
	r int = 7
}

pub type Num = u8

pub enum Tiny as u8 {
	a
}

pub interface HasR {
	r int
}

pub struct Box {
pub:
	k int
	cb fn () int = fn () int {
		return 9
	}
	v int = int(sizeof(Circle))
}
