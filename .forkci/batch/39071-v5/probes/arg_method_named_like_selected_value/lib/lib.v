module lib

import value { Mode }

pub fn keep(m Mode) Mode {
	return m
}

pub fn show[T](v T) string {
	return v.label()
}
