module main

import pkg.app.zone

fn same[T](value T) T {
	return value
}

fn main() {
	print('[${same(zone.next())}] ')
}
