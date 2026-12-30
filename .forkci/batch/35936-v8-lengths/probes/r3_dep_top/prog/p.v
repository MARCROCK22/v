module main

import pkg.zone

fn same[T](value T) T {
	return value
}

fn main() {
	print('[${same(zone.next())}] ')
}
