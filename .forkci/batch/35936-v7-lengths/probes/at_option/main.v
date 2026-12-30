module main

import lib.app.zone

struct Buffer {
mut:
	data [zone.limit]u8
}

fn get(b Buffer) ?[zone.limit]u8 {
	return b.data
}

fn main() {
	mut b := Buffer{}
	b.data[6] = 3
	row := get(b) or { return }
	println('${row.len} ${row[6]}')
	println(zone.total())
}
