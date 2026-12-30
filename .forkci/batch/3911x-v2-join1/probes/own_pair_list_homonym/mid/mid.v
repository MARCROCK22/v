module mid

pub struct Box[T] {
pub:
	v T
}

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
	b Pair[T, []Item]
}
