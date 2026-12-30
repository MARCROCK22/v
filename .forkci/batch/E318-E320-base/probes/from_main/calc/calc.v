module calc

@[params]
pub struct Opts {
pub:
	n int = 4
}

pub const create = build

fn build(o Opts) int {
	return o.n + 1000
}

