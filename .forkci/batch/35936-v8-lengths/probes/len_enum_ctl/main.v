module main

import lib.app.zone

fn same[T](value T) T {
	return value
}

struct Box {
	a [int(zone.Level.high)]u8
}

fn main() {
	a := [int(zone.Level.low)]int{}
	println('${a.len} ${sizeof(Box)} ${sizeof(zone.Own)} ${same(zone.sizes())}')
}
