module tags

pub struct Named {
pub:
	n int
}

pub fn (n Named) name() string {
	return 'module ${n.n}'
}
