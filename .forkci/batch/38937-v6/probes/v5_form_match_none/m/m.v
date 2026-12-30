module m

pub enum Kind {
	a
	b = 5
}


pub struct Box {
pub:
	k int
	v int = match Kind.b {
		.a { 1 }
		.b { 2 }
	}
}
