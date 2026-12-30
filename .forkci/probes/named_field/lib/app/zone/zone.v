module zone

import lib.zone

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
		n := zone.number() + 1
		s.number = n
		s.list << n
		s.list[0]
	}
}

pub fn outer_shared() zone.Shared {
	return zone.shared_value()
}

struct Holder {
mut:
	zone Shared
}

pub fn sum() string {
	mut h := Holder{}
	h.zone.items << 'q'
	x := State{}.number or { zone.limit + h.zone.items.len }
	return '${x} ${h.zone.items}'
}
