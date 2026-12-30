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

pub struct G {
pub:
	p Pair[int, fn (Item) int]
}
