module zone

import lib.zone { Level, number }

struct State {
mut:
	n ?int
}

pub fn next() int {
	mut s := State{}
	l := number()
	return s.n or {
		s.n = l + 1
		l + 1
	}
}

pub fn give() Level {
	return Level.high
}
