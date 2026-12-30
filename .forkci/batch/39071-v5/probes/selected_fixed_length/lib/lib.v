module lib

import value { Level }

pub fn f() int {
	a := [int(Level.high)]int{}
	return a.len
}
