module lib

import value { Mode }

pub fn keep(m Mode) Mode {
	return m
}

pub fn f[T](v T) string {
	g := v.label
	return g()
}
