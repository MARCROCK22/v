module lib

import value { Mode }

pub fn keep(m Mode) Mode {
	return m
}

pub fn f[T](l []T) []string {
	return l.map(it.label())
}
