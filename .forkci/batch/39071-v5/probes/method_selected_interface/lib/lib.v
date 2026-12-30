module lib

import value { Mode }

pub fn keep(m Mode) Mode {
	return m
}

pub interface Named {
	label() string
}

pub fn f[T](v T) string {
	n := Named(v)
	return n.label()
}
