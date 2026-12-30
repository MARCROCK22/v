module calc

@[params]
pub struct Opts {
pub:
	n int = 4
}

const create = build

fn build(k int, o Opts) int {
	return o.n + k + 1000
}

pub fn get() int {
	return create(2) + create(2, n: 6)
}
