module m

@[flag]
pub enum Perm {
	r
	w
	x
}

pub struct Box {
pub:
	k int
	v Perm = Perm.from(6) or { Perm.r }
}
