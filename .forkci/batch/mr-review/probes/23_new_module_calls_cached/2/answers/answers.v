module answers

import lib

pub fn answer() int {
	a, b := lib.both()
	return a + int(b)
}
