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

pub const size = 2

pub struct G[T] {
pub:
	p Pair[T, [size]int]
}
