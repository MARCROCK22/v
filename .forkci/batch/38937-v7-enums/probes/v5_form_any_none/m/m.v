module m

pub enum Kind {
	a
	b = 5
}


pub struct Box {
pub:
	k int
	v bool = [Kind.b].any(it == Kind.b)
}
