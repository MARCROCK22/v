module lib

pub fn used() int {
	return 1
}

#include "@DIR/thing.h"

@[typedef]
pub struct C.thing_t {
pub:
	a int
}

pub fn c_pair() (C.thing_t, int) {
	return C.thing_t{
		a: 1
	}, 2
}
