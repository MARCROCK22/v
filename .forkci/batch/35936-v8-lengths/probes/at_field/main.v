module main

import lib.app.zone

struct Buffer {
mut:
	data [zone.limit]u8
}

fn main() {
	mut b := Buffer{}
	b.data[6] = 3
	println('${b.data.len} ${b.data[6]} ${sizeof(Buffer)}')
	println(zone.total())
}
