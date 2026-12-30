module mid

pub struct Item {
pub:
	id int
}

pub struct Pair[A, B] {
pub:
	a A
	b B
}

pub struct G[T] {
pub:
	b Pair[T, Item]
}
