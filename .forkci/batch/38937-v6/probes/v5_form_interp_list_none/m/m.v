module m

pub enum Kind {
	a
	b = 5
}


pub struct Box {
pub:
	k int
	v string = '${[1]} ${int(Kind.b)}'
}
