module boxes

import sizes

@[params]
pub struct Opts {
pub:
	n int = sizes.size
	s string = sizes.name
}

pub fn show(o Opts) string {
	return '${o.n} ${o.s}'
}
