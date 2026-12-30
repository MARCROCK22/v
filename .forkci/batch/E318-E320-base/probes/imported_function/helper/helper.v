module helper

@[params]
pub struct Opts {
pub:
	n int = 4
}

pub fn build(o Opts) int {
	return o.n + 1000
}
