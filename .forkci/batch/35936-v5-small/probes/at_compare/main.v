module main

import lib.app.zone

struct Buffer {
mut:
	data [zone.limit]u8
}

fn main() {
	mut b := Buffer{}
	b.data[6] = 3
	mut c := Buffer{}
	println(b.data == c.data)
	c.data = b.data
	println(b.data == c.data)
	println(3 in c.data)
	println(zone.total())
}
