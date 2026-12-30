module hash

import hash

pub const limit = 77

struct State {
mut:
	number ?int
	list   []int
}

pub struct Shared {
pub mut:
	total f64
	items []string
}

const state = &State{}

pub fn next() int {
	mut s := unsafe { state }
	return s.number or {
		n := int(hash.sum64_string('a', 1) & 0) + 3
		s.number = n
		s.list << n
		s.list[0]
	}
}

