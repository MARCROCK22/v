module main

import lib.app.zone

struct Buffer {
mut:
	data [zone.limit]u8
}

fn size(row &[zone.limit]u8) int {
	return unsafe { (*row)[6] }
}

fn main() {
	mut b := Buffer{}
	b.data[6] = 3
	println(size(&b.data))
	println(zone.total())
}
