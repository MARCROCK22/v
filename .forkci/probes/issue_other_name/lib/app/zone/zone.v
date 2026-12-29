module zone

import lib.zone as other

struct State {
mut:
	number ?int
}

const state = &State{}

pub fn next() int {
	mut s := unsafe { state }
	return s.number or {
		n := other.number() + 1
		s.number = n
		n
	}
}
