module zone

const text = 'ab'

struct State {
mut:
	number ?int
}

const state = &State{}

pub fn number() int {
	mut s := unsafe { state }
	return s.number or {
		s.number = text.len
		text.len
	}
}
