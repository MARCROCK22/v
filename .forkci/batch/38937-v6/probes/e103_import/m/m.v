module m

import dep

@[params]
pub struct Cfg {
pub:
	n int = dep.size
}

pub fn draw(c Cfg) int {
	return c.n
}
