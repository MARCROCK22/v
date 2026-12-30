module main

import lib.app.zone

struct Buffer {
mut:
	data [zone.limit]u8
}

struct Held {
mut:
	rows map[string][zone.limit]u8
}

fn main() {
	mut b := Buffer{}
	b.data[6] = 3
	mut held := Held{}
	held.rows['a'] = b.data
	println('${held.rows['a'].len} ${held.rows['a'][6]}')
	println(zone.total())
}
