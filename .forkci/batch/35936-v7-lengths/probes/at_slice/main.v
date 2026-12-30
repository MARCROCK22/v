module main

import lib.app.zone

struct Buffer {
mut:
	data [zone.limit]u8
}

fn main() {
	mut b := Buffer{}
	b.data[6] = 3
	row := b.data[4..]
	println('${row} ${b}'.replace('\n', ''))
	println(zone.total())
}
