module main

import lib.app.zone

struct Buffer {
mut:
	data [zone.limit]u8
}

fn same[T](value T) T {
	return value
}

fn main() {
	mut b := Buffer{}
	b.data[6] = 3
	row := same[[zone.limit]u8](b.data)
	println('${row.len} ${row[6]}')
	println(zone.total())
}
