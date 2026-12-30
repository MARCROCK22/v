module zone

import os import lib.zone

fn unused_os() string { return os.args[0] }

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
