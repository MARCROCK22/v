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
	v int = if x := Kind.from_string('b') { int(x) } else { 1 }
}
