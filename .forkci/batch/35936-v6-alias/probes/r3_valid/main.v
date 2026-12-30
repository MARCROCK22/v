module main

import lib.app.zone

fn same[T](value T) T {
	return value
}

fn main() {
	println(same(zone.report()))
}
