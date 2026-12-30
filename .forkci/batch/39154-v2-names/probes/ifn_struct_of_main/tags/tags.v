module tags

pub interface Named {
	name() string
}

pub fn show(n Named) string {
	return n.name()
}
