module main

import lib.app.zone

struct Buffer {
mut:
	data [zone.limit]u8
}

fn main() {
	mut b := Buffer{}
	b.data[6] = 3
	mut rows := [][zone.limit]u8{}
	rows << b.data
	println('${rows[0].len} ${rows[0][6]}')
	println(zone.total())
}
