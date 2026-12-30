module m

pub enum Kind {
	a
	b = 5
}

pub struct Part {
pub:
	kind Kind
}

pub struct Box {
pub:
	k int
	cb fn () int = fn () int {
		return 9
	}
	v Part = Part{
		kind: Kind.b
	}
}
