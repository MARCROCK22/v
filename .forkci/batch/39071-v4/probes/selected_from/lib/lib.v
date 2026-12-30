module lib

import value { Level }

pub fn f() string {
	a := Level.from_string('high') or { Level.low }
	b := Level.from(9) or { Level.low }
	return '${int(a)} ${int(b)}'
}
