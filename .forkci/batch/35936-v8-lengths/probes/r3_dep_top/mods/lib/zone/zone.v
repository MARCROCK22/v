module zone

struct State {
mut:
	number ?int
}

const state = &State{}

pub fn number() int {
	mut s := unsafe { state }
	return s.number or {
		s.number = 2
		2
	}
}
