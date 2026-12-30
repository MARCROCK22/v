module m

@[flag]
pub enum Perm {
	r
	w
	x
}

pub const perm = Perm.r

pub struct Box {
pub:
	k int
	cb fn () int = fn () int {
		return 9
	}
	v bool = perm.has(Perm.r)
}
