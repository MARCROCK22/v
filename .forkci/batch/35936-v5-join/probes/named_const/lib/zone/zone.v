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

pub const zone = Pt{40, 2}

pub fn h() int {
	return zone.limit + zone.id
}
