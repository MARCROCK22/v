module lib

import value { Mode }

// keep uses the import.
pub fn keep(m Mode) Mode {
	return m
}

pub fn f[T](v T) string {
	x := T.from(1) or { v }
	return x.str()
}
