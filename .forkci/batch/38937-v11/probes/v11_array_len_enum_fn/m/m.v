module m

pub enum Size {
	one = 3
	two
}

pub struct Box {
pub:
	k int
	cb fn () int = fn () int {
		return 9
	}
	v []Size = []Size{len: 2}
}
