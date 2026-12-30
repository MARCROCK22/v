module m

pub enum Kind {
	a
	b = 5
}


pub struct Box {
pub:
	k int
	v []int = [Kind.b, .a].map(int(it))
}
