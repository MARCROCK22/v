module shapes

pub struct Big {
pub:
	n int
}

pub interface Shape {
	pair() (Big, int)
}

pub interface Unused {
	other() (Big, u16)
}

pub fn sum(s Shape) int {
	b, n := s.pair()
	return b.n + n
}
