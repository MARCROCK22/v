module m

pub enum Kind {
	a
	b = 5
}


pub struct Box {
pub:
	k int
	v []string = [Kind.b, .a].map(it.str())
}
