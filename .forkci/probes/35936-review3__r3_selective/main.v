module main

import lib.app.zone

fn same[T](value T) T {
	return value
}

fn main() {
	l := same(zone.give())
	f := fn [l] () int {
		return int(l)
	}
	println('${same(zone.next())} ${f()}')
}
