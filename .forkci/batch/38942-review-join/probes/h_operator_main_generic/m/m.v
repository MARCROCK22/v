module m

pub struct V {
pub:
	n int
}

pub fn (a V) == (b V) bool {
	return a.n == b.n
}

