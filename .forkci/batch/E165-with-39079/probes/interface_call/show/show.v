module show

pub interface Named {
	name() string
}

pub fn hello(n Named) string {
	return 'hello ' + n.name()
}
