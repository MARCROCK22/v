module third

import lib.app.zone

fn same[T](value T) T {
	return value
}

pub fn report() string {
	mut s := zone.outer_shared()
	rename := fn [mut s] () string {
		s.label += '!'
		return s.label
	}
	mut c := same(s)
	c.id++
	return '${rename()} ${c.id} ${same(zone.next())}'
}
