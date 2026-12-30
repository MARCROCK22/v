module lib

pub struct Two[A, B] {
pub:
	a A
	b B
}

pub fn used() int {
	return 1
}

pub interface Source {
	get() Two[int, string]
}

pub fn unused(s Source) int {
	return s.get().a
}
