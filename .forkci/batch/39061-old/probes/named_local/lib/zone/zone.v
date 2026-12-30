module zone

pub const limit = 5

struct State {
mut:
	label  string
	number ?int
}

pub struct Shared {
pub mut:
	label string
	id    int
}

const state = &State{}

pub fn number() int {
	mut s := unsafe { state }
	return s.number or {
		s.number = 2
		2
	}
}

pub fn shared_value() Shared {
	return Shared{'outer', 2}
}

pub struct Pt {
pub mut:
	limit int
	id    int
}

pub fn f(zone Pt) int {
	return zone.limit + zone.id
}

pub fn g() int {
	mut zone := Pt{1, 2}
	zone.limit++
	return zone.limit + limit
}
