module lib

import value { Mode }

// keep uses the import.
pub fn keep(m Mode) Mode {
	return m
}

pub fn f[T](v T) string {
	l := []T{len: 1}
	return '${l} ${[v]}'
}
