module lib

pub fn used() int {
	return 1
}

pub struct Big {
pub:
	n int
}

pub interface Shape {
	pair() (Big, int)
}

pub fn sum(s Shape) int {
	b, n := s.pair()
	return b.n + n
}
