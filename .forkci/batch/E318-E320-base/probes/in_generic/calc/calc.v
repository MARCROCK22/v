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

pub fn get[T](x T) string {
	return '${x} ${create()} ${create(n: 6)}'
}
