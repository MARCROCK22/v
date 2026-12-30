module m

pub enum Kind {
	a
	b = 5
}

@[params]
pub struct Wants {
pub:
	list []int = [Kind.b].map(int(it))
}

pub fn wants(w Wants) int {
	return w.list[0]
}

pub const size = 3

pub struct Box {
pub:
	k int
	v int = wants() + size
}
