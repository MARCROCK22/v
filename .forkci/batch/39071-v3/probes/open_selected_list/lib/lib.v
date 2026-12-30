module lib

import value { Mode }

pub fn keep(m Mode) Mode {
	return m
}

pub fn f[T](l []T) string {
	mut s := ''
	for v in l {
		s += match v {
			.y { 'y' }
			.on { 'on' }
		}
	}
	return s
}
