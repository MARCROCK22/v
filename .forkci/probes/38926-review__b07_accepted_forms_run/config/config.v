@[has_globals]
module config

pub struct Limits {
pub mut:
	size  int
	sides []int
}

pub fn (mut l Limits) grow() {
	l.size++
}

pub fn (l &Limits) get() int {
	return l.size
}

pub struct State {
pub mut:
	n int
}

pub fn (mut s State) bump() {
	s.n++
}

pub const limits = Limits{
	size:  1
	sides: [1, 2]
}
pub const sides = [1, 2]
pub const names = {
	'a': 1
}
pub const state = &State{}

pub __global counter = 1

pub __global glimits = Limits{}
