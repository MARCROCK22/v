module lib

import value { Mode }

// keep uses the import.
pub fn keep(m Mode) Mode {
	return m
}

pub fn f[T](v T) string {
	mut s := v.str()
	$for x in T.values {
		s += ' ${x.name}=${int(x.value)}'
	}
	return s
}
