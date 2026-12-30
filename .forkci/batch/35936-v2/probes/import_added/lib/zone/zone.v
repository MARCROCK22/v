module zone

struct State {
mut:
	n ?string
}

const state = &State{}

pub fn number() int {
	mut s := unsafe { state }
	s.n = 'x'
	return 2
}
