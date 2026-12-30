module main

import lib.app.zone

fn same[T](value T) T {
	return value
}

fn main() {
	println('${same(zone.bump())} ${same(zone.bump())} ${zone.all} ${zone.first} ${zone.names}')
}
