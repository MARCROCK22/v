module user

import m

pub enum Level {
	a = m.size
	b
}

pub fn value(l Level) int {
	return int(l)
}

pub fn is_b(n int) bool {
	return n == int(Level.b)
}
