module main

import lib.app.zone

fn same[T](value T) T {
	return value
}

fn main() {
	for line in same(zone.report()) {
		println(line)
	}
}
