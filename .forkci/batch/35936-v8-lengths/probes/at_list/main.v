module main

import lib.app.zone

struct Buffer {
mut:
	data [zone.limit]u8
}

struct Held {
mut:
	rows [][zone.limit]u8
}

fn main() {
	mut b := Buffer{}
	b.data[6] = 3
	mut held := Held{}
	held.rows << b.data
	println('${held.rows[0].len} ${held.rows[0][6]}')
	println(zone.total())
}
