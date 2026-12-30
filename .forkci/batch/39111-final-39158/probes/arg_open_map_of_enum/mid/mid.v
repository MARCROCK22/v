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

pub enum Mode {
	off
	on = 4
}

pub struct G[T] {
pub:
	p Pair[T, map[Mode]T]
}
