module calc

@[params]
pub struct Opts {
pub:
	n int = 4
	m int = 1
}

const create = build

fn build(o Opts) int {
	return o.n * o.m + 1000
}

pub fn get() int {
	return create(n: 6, m: 2)
}
