module m

import deep.fmtx as f

pub struct V {
pub:
	n int
}

pub fn (a V) == (b V) bool {
	return f.text(a.n) == f.text(b.n)
}
