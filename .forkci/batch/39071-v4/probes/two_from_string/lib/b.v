module lib

import value { Mode }

pub fn b() int {
	return int(Mode.from_string('other') or { Mode.off })
}
