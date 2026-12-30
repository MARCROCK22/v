module lib

pub struct Two[A, B] {
pub:
	a A
	b B
}

pub fn used() int {
	return 1
}

pub fn unused(b ...Two[int, string]) int {
	return b[0].a + b[0].b.len
}
