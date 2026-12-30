module stdatomic

import sync.stdatomic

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
		mut v := i64(2)
		stdatomic.add_i64(&v, 1)
		n := int(v)
		s.number = n
		s.list << n
		s.list[0]
	}
}

