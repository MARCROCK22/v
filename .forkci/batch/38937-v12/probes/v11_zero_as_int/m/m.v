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
	v int = int(Perm.zero()) + 3
}
