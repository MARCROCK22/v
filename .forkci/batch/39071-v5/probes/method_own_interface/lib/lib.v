module lib

pub enum Mode {
	off
	on = 4
	label
	next
}

pub interface Named {
	label() string
}

pub fn f[T](v T) string {
	n := Named(v)
	return n.label()
}
