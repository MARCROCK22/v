module mid

pub struct Pair[A, B] {
pub:
	a A
	b B
}

pub const size = 2

pub struct G {
pub:
	p Pair[int, [size]int]
}
