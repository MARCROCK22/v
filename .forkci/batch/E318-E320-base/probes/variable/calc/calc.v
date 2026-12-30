module calc

@[params]
pub struct Opts {
pub:
	n int = 4
}

const create = build

fn build(o Opts) int {
	return o.n + 1000
}

pub fn get() int {
	x := create()
	return x + create(n: 1)
}
