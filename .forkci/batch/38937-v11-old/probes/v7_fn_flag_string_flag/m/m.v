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
	cb fn () int = fn () int {
		return 9
	}
	v Perm = Perm.from_string('w') or { Perm.r }
}
