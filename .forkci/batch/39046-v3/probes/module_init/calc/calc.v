module calc

const inc = add_thousand

fn add_thousand(n int) int {
	return n + 1000
}

@[heap]
struct State {
mut:
	n int
}

const state = &State{}

fn init() {
	mut s := unsafe { state }
	s.n = inc(1)
}

pub fn get() int {
	return state.n
}
