module main

import lib.app.zone

struct Buffer {
mut:
	data [zone.limit]u8
}

fn main() {
	mut b := Buffer{}
	b.data[6] = 1
	println('${b.data.len} ${sizeof(Buffer)} ${zone.total()}')
}
