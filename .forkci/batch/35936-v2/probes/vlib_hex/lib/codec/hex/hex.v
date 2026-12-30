module hex

import encoding.hex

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
		n := hex.encode([u8(1)]).len + 1
		s.number = n
		s.list << n
		s.list[0]
	}
}


pub fn encode(b []u8) string {
	return 'own${b.len}'
}
