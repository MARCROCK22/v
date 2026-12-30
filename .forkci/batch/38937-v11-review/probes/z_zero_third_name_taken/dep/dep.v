module dep

pub enum Kind {
	a
	b = 5
}

@[flag]
pub enum Perm {
	r
	w
	x
}

pub struct Circle {
pub:
	r int = 7
	q int = 8
}
