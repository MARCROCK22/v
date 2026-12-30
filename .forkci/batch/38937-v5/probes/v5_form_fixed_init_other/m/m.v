module m

pub enum Kind {
	a
	b = 5
}


pub struct Box {
pub:
	k int
	v [2]Kind = [2]Kind{init: Kind.b}
}
