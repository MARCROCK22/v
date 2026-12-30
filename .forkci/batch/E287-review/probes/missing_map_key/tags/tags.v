module tags

pub struct Named {
pub:
	n int = 4
}

pub fn (s Named) name() string {
	return 'struct ${s.n}'
}

pub struct Outer {
	Named
pub:
	m int = 5
}

pub type Other = Named

pub fn convert[T, I](x T) I {
	return I(x)
}

pub fn collect[T, I](x T) []I {
	mut list := []I{}
	list << x
	return list
}
