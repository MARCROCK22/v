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
	v Perm = Perm.from_string('w') or { Perm.r }
}
