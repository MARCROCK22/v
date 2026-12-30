module zone_test

import lib.app.zone

fn same[T](value T) T {
	return value
}

fn test_shared() {
	mut s := zone.outer_shared()
	rename := fn [mut s] () string {
		s.label += '!'
		return s.label
	}
	mut c := same(s)
	c.id++
	assert rename() == 'outer!'
	assert c.id == 3
	assert same(zone.next()) == 3
}
