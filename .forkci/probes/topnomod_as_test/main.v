module main

import zone

fn same[T](value T) T {
	return value
}

fn main() {
	println(same(zone.next()))
}
