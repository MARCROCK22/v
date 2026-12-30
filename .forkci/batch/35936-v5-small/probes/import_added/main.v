module main

import lib.app.zone

fn same[T](value T) T {
	return value
}

fn main() {
	print(same(zone.next()))
}
