module calc

@[params]
pub struct Opts {
pub:
	n int = 4
}

const make = build

fn build(o Opts) int {
	return o.n + 1000
}

pub fn get() string {
	return '${make()} ${make(n: 6)}'
}
