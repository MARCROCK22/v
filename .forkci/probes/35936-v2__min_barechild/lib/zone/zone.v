module zone

import zone

struct Item {
mut:
	a int
}

pub fn f() int {
	mut s := &Item{}
	s.a = zone.g()
	return s.a
}
