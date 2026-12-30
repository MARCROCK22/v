module third

import lib.app.zone

fn same[T](value T) T {
	return value
}

pub fn f() int {
	mut s := same(zone.low())
	s.a++
	return s.a
}
