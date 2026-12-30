module zone

import lib.zone

pub const limit = 77

pub fn total() int {
	return zone.number()
}

pub struct State {
	n int
}

pub struct Shared {
	m int
}

pub fn next() int {
	mut s := Shared{}
	s = zone.shared_value()
	return s.m
}
