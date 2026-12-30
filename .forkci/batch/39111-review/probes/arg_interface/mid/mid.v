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

pub interface Get {
	get() int
}

pub fn (i Item) get() int {
	return i.id
}

pub struct G[T] {
pub:
	p Pair[T, Get]
}
