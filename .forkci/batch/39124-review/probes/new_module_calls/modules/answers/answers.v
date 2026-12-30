module answers

import lib

pub fn answer() int {
	a, b := lib.unused()
	return a.value + b + 39
}
