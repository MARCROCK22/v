module m

pub enum Kind {
	a
	b = 5
}


pub struct Box {
pub:
	k int
	cb fn () int = fn () int {
		return 9
	}
	v map[string]Kind = {
		'k': Kind.b
	}
}
