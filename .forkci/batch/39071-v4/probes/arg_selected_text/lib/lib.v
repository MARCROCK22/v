module lib

import value { Mode }

// keep uses the import.
pub fn keep(m Mode) Mode {
	return m
}

pub fn f[T](v T) string {
	return '${v} ${v.str()} ${int(v)}'
}
