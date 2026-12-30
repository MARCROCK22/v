module calc

@[params]
pub struct Opts {
pub:
	n int = 4
}

const create = fn (o Opts) int {
	return o.n + 1000
}

fn build(o Opts) int {
	return create(o)
}

pub fn get() int {
	return create() + create(n: 6)
}
