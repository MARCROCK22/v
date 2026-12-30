module n

pub enum Kind {
	b = 3
	a
}

pub struct Box {
pub:
	k int
	v []int = [Kind.b].map(int(it))
}
