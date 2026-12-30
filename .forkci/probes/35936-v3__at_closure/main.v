module main

import lib.app.zone

struct Buffer {
mut:
	data [zone.limit]u8
}

fn main() {
	mut b := Buffer{}
	b.data[6] = 3
	size := fn (row [zone.limit]u8) int {
		return row.len + row[6]
	}
	println(size(b.data))
	println(zone.total())
}
