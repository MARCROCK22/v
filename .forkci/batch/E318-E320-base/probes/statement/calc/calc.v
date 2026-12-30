module calc

@[params]
pub struct Opts {
pub:
	n int = 4
}

const create = build

fn build(o Opts) {
	println('made ${o.n}')
}

pub fn get() int {
	create()
	return 1
}
