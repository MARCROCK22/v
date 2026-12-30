module main

import lib.zone

fn same[T](value T) T {
	return value
}

fn main() {
	println(same(zone.next()))
}
