module main

import lib.app.zone

struct Buffer {
mut:
	data [zone.limit]u8
}

fn set(mut row [zone.limit]u8) {
	row[5] = 4
}

fn main() {
	mut b := Buffer{}
	b.data[6] = 3
	set(mut b.data)
	println(b.data)
	println(zone.total())
}
