module lib

import value { Mode }

pub fn b() int {
	l := [int(Mode.on)]int{}
	return l.len
}
