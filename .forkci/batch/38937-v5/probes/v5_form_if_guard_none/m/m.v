module m

pub enum Kind {
	a
	b = 5
}

pub fn find(n int) ?int {
	return if n > 0 { n } else { none }
}

pub struct Box {
pub:
	k int
	v int = if x := find(1) { int(Kind.b) + x } else { 0 }
}
