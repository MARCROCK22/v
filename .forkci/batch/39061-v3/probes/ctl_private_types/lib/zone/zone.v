module zone

struct State {
mut:
	count int
}

pub fn number() int {
	mut s := State{5}
	s.count++
	return s.count
}
