module m

pub enum Kind {
	a
	b = 5
}

pub fn (k Kind) twice() int {
	return int(k) * 2
}

pub struct Box {
pub:
	k int
	cb fn () int = fn () int {
		return 9
	}
	v int = Kind.b.twice()
}
