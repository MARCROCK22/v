module lib

import value { Mode }

pub fn keep(m Mode) Mode {
	return m
}

pub fn f[T](v T) string {
	match v {
		.y { return 'y' }
		.on { return 'on' }
	}
}
