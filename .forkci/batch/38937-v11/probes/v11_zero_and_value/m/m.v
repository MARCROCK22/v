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
	v Perm = Perm.zero() | Perm.w
}
