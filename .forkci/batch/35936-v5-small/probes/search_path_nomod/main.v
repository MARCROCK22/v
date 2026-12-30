module main

import pkg.app.zone

fn same[T](value T) T {
	return value
}

fn main() {
	mut s := zone.outer_shared()
	rename := fn [mut s] () string {
		s.label += '!'
		return s.label
	}
	mut c := same(s)
	c.id++
	println('${rename()} ${c.id} ${same(zone.next())}')
}
