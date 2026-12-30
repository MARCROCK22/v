module lib

import value { Level }

pub fn f() string {
	mut s := ''
	$for v in Level.values {
		s += '${v.name}=${int(v.value)} '
	}
	return s + 'end'
}
