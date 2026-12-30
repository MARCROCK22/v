module mid

pub struct Pair[A, B] {
pub:
	a A
	b B
}

pub enum Mode {
	off
	on = 4
}

pub struct G {
pub:
	p Pair[int, map[Mode]int]
}
