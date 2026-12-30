module mid

pub struct Pair[A, B] {
pub:
	a A
	b B
}

pub struct Item {
pub:
	id int
}

pub type Any = Item | int

pub struct G[T] {
pub:
	p Pair[T, Any]
}
