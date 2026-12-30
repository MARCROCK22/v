module zone

import lib.zone

struct State {
mut:
	number ?int
}

const state = &State{}

pub fn next() int {
	mut s := unsafe { state }
	return s.number or {
		n := zone.number() + 1
		s.number = n
		n
	}
}
